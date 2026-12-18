@Timeout(Duration(seconds: 30))
library;

import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:math' as math;
import 'dart:typed_data';

import 'package:fake_cloud_firestore/fake_cloud_firestore.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:image/image.dart' as img;
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'package:throttleiq/core/cloud/outbox_service.dart';
import 'package:throttleiq/core/database/daos/maintenance_dao.dart';
import 'package:throttleiq/core/database/daos/outbox_dao.dart';
import 'package:throttleiq/core/database/database_helper.dart';
import 'package:throttleiq/core/utils/bike_image_resolver.dart';
import 'package:throttleiq/features/maintenance/data/services/receipt_backup_service.dart';

/// Phase 6b (§95.5): receipt compression size cap, outbox base64 upload/delete,
/// lazy restore cache, and orphan cleanup on MaintenanceDao.delete.
void main() {
  sqfliteFfiInit();

  Uint8List makeNoisyPhoto({required int width, required int height}) {
    final image = img.Image(width: width, height: height);
    final rng = math.Random(42);
    for (var y = 0; y < height; y++) {
      for (var x = 0; x < width; x++) {
        image.setPixelRgba(
          x,
          y,
          rng.nextInt(256),
          rng.nextInt(256),
          rng.nextInt(256),
          255,
        );
      }
    }
    return Uint8List.fromList(img.encodePng(image));
  }

  group('compressReceiptImage', () {
    test('resizes to <= 1280px and stays within ~200 KB JPEG', () {
      final raw = makeNoisyPhoto(width: 2400, height: 1600);
      final compressed = compressReceiptImage(raw);
      expect(compressed.length, lessThanOrEqualTo(kReceiptTargetBytes));
      final decoded = img.decodeJpg(compressed);
      expect(decoded, isNotNull);
      expect(math.max(decoded!.width, decoded.height),
          lessThanOrEqualTo(kReceiptMaxEdge));
    });

    test('throws FormatException on invalid image bytes', () {
      expect(
        () => compressReceiptImage(Uint8List.fromList([1, 2, 3, 4])),
        throwsFormatException,
      );
    });
  });

  group('ReceiptBackupService + Outbox + MaintenanceDao', () {
    late Database db;
    late Directory tmpDir;
    late FakeFirebaseFirestore fs;

    setUp(() async {
      databaseFactory = databaseFactoryFfi;
      db = await databaseFactory.openDatabase(inMemoryDatabasePath);
      await db.execute('PRAGMA foreign_keys = ON');
      await DatabaseHelper.instance.createSchemaForTesting(db);
      DatabaseHelper.overrideDatabaseForTesting(db);
      tmpDir = await Directory.systemTemp.createTemp('receipt_backup_test');
      BikeImageResolver.cachedDocumentsDirectoryPath = tmpDir.path;
      fs = FakeFirebaseFirestore();
      await db.insert('bikes', {
        'id': 'b1',
        'user_id': 'u1',
        'brand': 'Bajaj',
        'model': 'Pulsar 150',
        'created_at': '2026-01-01T00:00:00.000Z',
      });
    });

    tearDown(() async {
      BikeImageResolver.cachedDocumentsDirectoryPath = null;
      DatabaseHelper.overrideDatabaseForTesting(null);
      await db.close();
      if (await tmpDir.exists()) await tmpDir.delete(recursive: true);
    });

    test('uploads base64 receipt through outbox and restores lazily to cache',
        () async {
      final source = File('${tmpDir.path}/picked.png')
        ..writeAsBytesSync(makeNoisyPhoto(width: 1800, height: 1200));
      final saved = await ReceiptBackupService.saveCompressedReceipt(
        source,
        receiptId: 'rcpt-1',
        documentsDirectory: tmpDir,
      );
      expect(saved.sizeBytes, lessThanOrEqualTo(kReceiptTargetBytes));
      expect(File(saved.path).existsSync(), isTrue);

      final outbox = OutboxService(
        dao: OutboxDao(),
        firestore: fs,
        currentUid: () => 'u1',
      );
      await outbox.enqueueReceiptUpload(
        uid: 'u1',
        receiptId: 'rcpt-1',
        localPath: saved.path,
      );
      await outbox.drain();

      final doc = await fs.doc('users/u1/receipts/rcpt-1').get();
      expect(doc.exists, isTrue);
      final encoded = doc.data()!['data'] as String;
      expect(encoded.length, lessThan(kReceiptMaxBase64Chars));
      expect(base64Decode(encoded), File(saved.path).readAsBytesSync());

      // Simulate reinstall: local file is gone.
      await File(saved.path).delete();
      expect(
        BikeImageResolver.resolveReceiptSync(saved.path,
            receiptId: 'rcpt-1', documentsDirectory: tmpDir),
        isNull,
      );

      final service = ReceiptBackupService(firestore: fs);
      final restored = await service.resolveOrFetch(
        receiptPath: '/old/phone/Documents/receipts/rcpt-1.jpg',
        receiptId: 'rcpt-1',
        uid: 'u1',
        documentsDirectory: tmpDir,
      );
      expect(restored, isNotNull);
      expect(File(restored!).existsSync(), isTrue);
      expect(base64Decode(encoded), File(restored).readAsBytesSync());
    });

    test(
        'MaintenanceDao.delete removes cloud doc only when last reference goes',
        () async {
      final receiptsDir = Directory('${tmpDir.path}/receipts')..createSync();
      final cached = File('${receiptsDir.path}/rcpt-shared.jpg')
        ..writeAsBytesSync([1, 2, 3]);
      await fs.doc('users/u1/receipts/rcpt-shared').set({
        'id': 'rcpt-shared',
        'data': base64Encode([1, 2, 3]),
      });

      final orphaned = <String>[];
      final outbox = OutboxService(
        dao: OutboxDao(),
        firestore: fs,
        currentUid: () => 'u1',
      );
      final dao = MaintenanceDao(
        onReceiptOrphaned: (rid) async {
          orphaned.add(rid);
          await outbox.enqueueReceiptDelete(uid: 'u1', receiptId: rid);
        },
      );

      for (final id in ['m1', 'm2']) {
        await dao.insert({
          'id': id,
          'bike_id': 'b1',
          'service_type': id == 'm1' ? 'oilChange' : 'chain',
          'date': '2026-10-01T00:00:00.000Z',
          'odometer_km': 1000.0,
          'receipt_path': cached.path,
          'receipt_id': 'rcpt-shared',
          'created_at': '2026-10-01T00:00:00.000Z',
        });
      }

      // First delete leaves m2 referencing rcpt-shared: keep file & cloud doc.
      await dao.delete('m1', userId: 'u1');
      expect(orphaned, isEmpty);
      expect(cached.existsSync(), isTrue);
      expect(
          (await fs.doc('users/u1/receipts/rcpt-shared').get()).exists, isTrue);

      // Last reference gone: local file, outbox upload, and cloud doc removed.
      await dao.delete('m2', userId: 'u1');
      await outbox.drain();
      expect(orphaned, ['rcpt-shared']);
      expect(cached.existsSync(), isFalse);
      expect((await fs.doc('users/u1/receipts/rcpt-shared').get()).exists,
          isFalse);
    });
  });
}
