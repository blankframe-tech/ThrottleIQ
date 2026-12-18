import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:isolate';
import 'dart:typed_data';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image/image.dart' as img;
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:uuid/uuid.dart';

import '../../../../core/cloud/firebase_providers.dart';
import '../../../../core/utils/bike_image_resolver.dart';
import '../../../../core/utils/error_reporter.dart';
import '../../../auth/presentation/providers/auth_provider.dart';

const int kReceiptMaxEdge = 1280;
const int kReceiptTargetBytes = 200 * 1024;
const int kReceiptMaxBase64Chars = 899999;

/// Compresses a maintenance receipt image to at most [maxEdge] px on its
/// longest side and ~[targetBytes] JPEG, stripping EXIF/text metadata (§95.5).
///
/// Pure so it can run inside [Isolate.run] and in unit tests without platform
/// channels. Throws [FormatException] if [rawBytes] cannot be decoded.
Uint8List compressReceiptImage(
  Uint8List rawBytes, {
  int maxEdge = kReceiptMaxEdge,
  int targetBytes = kReceiptTargetBytes,
}) {
  final decoder = img.findDecoderForData(rawBytes);
  final decoded = decoder?.decode(rawBytes);
  if (decoder == null || decoded == null) {
    throw const FormatException('Unsupported receipt image format.');
  }
  var current = img.bakeOrientation(decoded);
  current.exif = img.ExifData();
  current.textData = null;

  if (current.width > maxEdge || current.height > maxEdge) {
    current = current.width >= current.height
        ? img.copyResize(current, width: maxEdge)
        : img.copyResize(current, height: maxEdge);
  }

  var out = Uint8List(0);
  for (final quality in const [82, 72, 62, 52, 42, 32]) {
    out = Uint8List.fromList(img.encodeJpg(current, quality: quality));
    if (out.length <= targetBytes) return out;
  }

  for (final edge in const [960, 720, 540, 360]) {
    if (current.width > edge || current.height > edge) {
      current = current.width >= current.height
          ? img.copyResize(current, width: edge)
          : img.copyResize(current, height: edge);
    }
    for (final quality in const [60, 45, 30]) {
      out = Uint8List.fromList(img.encodeJpg(current, quality: quality));
      if (out.length <= targetBytes) return out;
    }
  }
  return out;
}

/// Compresses picked receipts locally and lazily restores missing receipt
/// photos from `users/{uid}/receipts/{receiptId}` (§95.5).
class ReceiptBackupService {
  ReceiptBackupService({
    required FirebaseFirestore firestore,
  }) : _firestore = firestore;

  final FirebaseFirestore _firestore;
  final Map<String, Future<String?>> _inFlight = {};

  /// Reads [source], compresses it off the UI isolate, and caches it under
  /// `Documents/receipts/<receiptId>.jpg`.
  static Future<({String receiptId, String path, int sizeBytes})>
      saveCompressedReceipt(
    File source, {
    String? receiptId,
    Directory? documentsDirectory,
  }) async {
    final id = receiptId ?? const Uuid().v4();
    final raw = await source.readAsBytes();
    final compressed = await Isolate.run(() => compressReceiptImage(raw));
    final dir = documentsDirectory ?? await getApplicationDocumentsDirectory();
    BikeImageResolver.cachedDocumentsDirectoryPath ??= dir.path;
    final folder = Directory(p.join(dir.path, 'receipts'));
    if (!await folder.exists()) await folder.create(recursive: true);
    final dest = File(p.join(folder.path, '$id.jpg'));
    await dest.writeAsBytes(compressed, flush: true);
    return (receiptId: id, path: dest.path, sizeBytes: compressed.length);
  }

  /// Resolves a local receipt if present; otherwise fetches its base64 backup
  /// from `users/{uid}/receipts/{receiptId}`, caches it on disk, and returns
  /// the cached file path. Concurrent requests for the same [receiptId] share
  /// one Firestore read.
  Future<String?> resolveOrFetch({
    String? receiptPath,
    String? receiptId,
    String? uid,
    Directory? documentsDirectory,
  }) async {
    final local = await BikeImageResolver.resolveReceipt(
      receiptPath,
      receiptId: receiptId,
      documentsDirectory: documentsDirectory,
    );
    if (local != null) return local;
    if (receiptId == null || receiptId.isEmpty || uid == null || uid.isEmpty) {
      return null;
    }
    final key = '$uid:$receiptId';
    final pending = _inFlight[key];
    if (pending != null) return pending;

    final task = _fetchAndCache(
      uid: uid,
      receiptId: receiptId,
      documentsDirectory: documentsDirectory,
    );
    _inFlight[key] = task;
    try {
      return await task;
    } finally {
      _inFlight.remove(key);
    }
  }

  Future<String?> _fetchAndCache({
    required String uid,
    required String receiptId,
    Directory? documentsDirectory,
  }) async {
    try {
      final snap = await _firestore
          .collection('users')
          .doc(uid)
          .collection('receipts')
          .doc(receiptId)
          .get();
      final encoded = snap.data()?['data'];
      if (encoded is! String || encoded.isEmpty) return null;
      final bytes = base64Decode(encoded);
      final dir =
          documentsDirectory ?? await getApplicationDocumentsDirectory();
      BikeImageResolver.cachedDocumentsDirectoryPath ??= dir.path;
      final folder = Directory(p.join(dir.path, 'receipts'));
      if (!await folder.exists()) await folder.create(recursive: true);
      final dest = File(p.join(folder.path, '$receiptId.jpg'));
      await dest.writeAsBytes(bytes, flush: true);
      return dest.path;
    } catch (e, st) {
      reportSilently(e, st, where: 'receipt.fetchAndCache');
      return null;
    }
  }

  /// Deletes the local cached receipt file for [receiptId] if present.
  static Future<void> deleteLocalCache(
    String receiptId, {
    Directory? documentsDirectory,
  }) async {
    try {
      final docsPath = documentsDirectory?.path ??
          BikeImageResolver.cachedDocumentsDirectoryPath ??
          (await getApplicationDocumentsDirectory()).path;
      final file = File(p.join(docsPath, 'receipts', '$receiptId.jpg'));
      if (await file.exists()) await file.delete();
    } on FileSystemException {
      // Already gone.
    } catch (e, st) {
      reportSilently(e, st, where: 'receipt.deleteLocalCache');
    }
  }
}

final receiptBackupServiceProvider = Provider<ReceiptBackupService>((ref) {
  return ReceiptBackupService(firestore: ref.watch(firestoreProvider));
});

final resolvedReceiptPathProvider = FutureProvider.autoDispose
    .family<String?, ({String? receiptPath, String? receiptId})>(
  (ref, key) async {
    final uid = ref.watch(currentUserProvider)?.uid;
    return ref.watch(receiptBackupServiceProvider).resolveOrFetch(
          receiptPath: key.receiptPath,
          receiptId: key.receiptId,
          uid: uid,
        );
  },
);
