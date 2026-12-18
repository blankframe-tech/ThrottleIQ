import 'dart:io';

import 'package:fake_cloud_firestore/fake_cloud_firestore.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:throttleiq/core/services/cloudinary_upload_service.dart';
import 'package:throttleiq/features/poi_directory/data/repositories/review_repository.dart';

/// Records each upload; throws for any path in [failing].
class _FakeUploads extends CloudinaryUploadService {
  _FakeUploads() : super(firestore: FakeFirebaseFirestore(), uid: () => null);

  final calls = <({String path, String folder})>[];
  final failing = <String>{};

  @override
  Future<String> upload(File file, {required String folder}) async {
    calls.add((path: file.path, folder: folder));
    if (failing.contains(file.path)) throw const SocketException('offline');
    return 'https://res.cloudinary.com/vjvcigkt/image/upload/$folder/${file.uri.pathSegments.last}';
  }
}

void main() {
  late _FakeUploads uploads;
  late ReviewRepository repo;

  setUp(() {
    uploads = _FakeUploads();
    repo = ReviewRepository(
        firestore: FakeFirebaseFirestore(), uploadService: uploads);
  });

  test('uploads to the author\'s own reviewPhotos folder, in order', () async {
    final urls =
        await repo.uploadReviewPhotos('u1', ['/tmp/a.jpg', '/tmp/b.jpg'], {});

    expect(urls, [
      'https://res.cloudinary.com/vjvcigkt/image/upload/reviewPhotos/u1/a.jpg',
      'https://res.cloudinary.com/vjvcigkt/image/upload/reviewPhotos/u1/b.jpg',
    ]);
    expect(uploads.calls.map((c) => c.folder).toSet(), {'reviewPhotos/u1'});
  });

  test('no photos uploads nothing', () async {
    expect(await repo.uploadReviewPhotos('u1', const [], {}), isEmpty);
    expect(uploads.calls, isEmpty);
  });

  test('a retry after a failure only re-sends the photos that did not land',
      () async {
    final cache = <String, String>{};
    final paths = ['/tmp/a.jpg', '/tmp/b.jpg', '/tmp/c.jpg'];
    uploads.failing.add('/tmp/b.jpg');

    await expectLater(repo.uploadReviewPhotos('u1', paths, cache),
        throwsA(isA<SocketException>()));
    expect(cache.keys, ['/tmp/a.jpg']);

    uploads.failing.clear();
    uploads.calls.clear();
    final urls = await repo.uploadReviewPhotos('u1', paths, cache);

    expect(uploads.calls.map((c) => c.path), ['/tmp/b.jpg', '/tmp/c.jpg']);
    expect(urls, hasLength(3));
    expect(urls.first, endsWith('/a.jpg'));
  });
}
