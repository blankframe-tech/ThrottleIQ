@Timeout(Duration(seconds: 30))
library;

import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'package:throttleiq/core/cloud/outbox_service.dart';
import 'package:throttleiq/core/database/daos/outbox_dao.dart';
import 'package:throttleiq/core/database/database_helper.dart';
import 'package:throttleiq/features/social/data/repositories/ride_share_repository.dart';

/// Covers the offline write queue behind "end a ride / share a ride with no
/// connection" (DOCS/Handoff for agents and Todos/issues_open.md or issues_fixed.md §25).
///
/// The DAO half runs against a REAL in-memory SQLite, same reasoning as
/// `bike_dao_delete_test.dart`: the queue's whole job is to still be there
/// after the process dies, and that is a property of the storage, not of a
/// mock. The delivery half is not covered here — it needs a live Firestore
/// and is what the emulator/manual pass is for; what IS covered is that an
/// undelivered intent survives, comes back in order, and backs off.
void main() {
  sqfliteFfiInit();

  group('outboxBackoff', () {
    test('starts at 30s and doubles', () {
      expect(outboxBackoff(0), const Duration(seconds: 30));
      expect(outboxBackoff(1), const Duration(minutes: 1));
      expect(outboxBackoff(2), const Duration(minutes: 2));
      expect(outboxBackoff(3), const Duration(minutes: 4));
    });

    test('caps at 30 minutes rather than growing without bound', () {
      expect(outboxBackoff(10), const Duration(minutes: 30));
      expect(outboxBackoff(50), const Duration(minutes: 30));
      // The guard that matters: a large attempt count must not overflow the
      // shift into a negative or absurd duration.
      expect(outboxBackoff(1000), const Duration(minutes: 30));
    });

    test('never returns a negative or zero delay', () {
      for (var i = 0; i < 100; i++) {
        expect(outboxBackoff(i).inSeconds, greaterThan(0));
      }
    });
  });

  group('OutboxDao', () {
    late Database db;
    late OutboxDao dao;

    setUp(() async {
      databaseFactory = databaseFactoryFfi;
      db = await databaseFactory.openDatabase(inMemoryDatabasePath);
      await db.execute('PRAGMA foreign_keys = ON');
      await DatabaseHelper.instance.createSchemaForTesting(db);
      DatabaseHelper.overrideDatabaseForTesting(db);
      dao = OutboxDao();
    });

    tearDown(() async {
      DatabaseHelper.overrideDatabaseForTesting(null);
      await db.close();
    });

    test('a queued intent survives and round-trips its payload', () async {
      await dao.enqueue(
        id: 'share:ride-1',
        kind: OutboxKind.shareRide,
        payload: {
          'rideId': 'ride-1',
          'distanceKm': 12.5,
          'polyline': [
            [23.8, 90.4],
            [23.9, 90.5],
          ],
        },
      );

      final entries = await dao.all();
      expect(entries, hasLength(1));
      expect(entries.single.kind, OutboxKind.shareRide);
      expect(entries.single.payload['rideId'], 'ride-1');
      expect(entries.single.payload['distanceKm'], 12.5);
      expect((entries.single.payload['polyline'] as List).first, [23.8, 90.4]);
      expect(entries.single.attempts, 0);
    });

    test('enqueueShareRide persists maxSpeedKmh and all fields in payload',
        () async {
      final service = OutboxService(dao: dao);
      final enqueued = await service.enqueueShareRide(
        rideId: 'ride-test-1',
        userId: 'user-1',
        userName: 'Zulfikar',
        userPhotoUrl: 'https://example.com/photo.jpg',
        bikeId: 'bike-1',
        bikeName: 'Honda CBR',
        bikeType: '160cc',
        rideDate: DateTime.parse('2026-09-09T10:00:00Z'),
        distanceKm: 4.0,
        durationSeconds: 956,
        movingSeconds: 700,
        maxSpeedKmh: 48.5,
        polyline: const [],
        audience: 'public',
        attemptNow: false,
      );

      expect(enqueued, isFalse);
      final entries = await dao.all();
      expect(entries, hasLength(1));
      final payload = entries.single.payload;
      expect(payload['rideId'], 'ride-test-1');
      expect(payload['distanceKm'], 4.0);
      expect(payload['durationSeconds'], 956);
      expect(payload['movingSeconds'], 700);
      expect(payload['maxSpeedKmh'], 48.5);
    });

    group('the immediate attempt is scoped to the signed-in rider (§78.29)',
        () {
      Future<bool> share(OutboxService service, {required String owner}) =>
          service.enqueueShareRide(
            rideId: 'ride-scope-1',
            userId: owner,
            userName: 'A',
            userPhotoUrl: '',
            bikeId: 'bike-1',
            bikeName: 'Honda CBR',
            bikeType: '160cc',
            rideDate: DateTime.parse('2026-09-09T10:00:00Z'),
            distanceKm: 1,
            durationSeconds: 60,
            maxSpeedKmh: 30,
            polyline: const [],
            audience: 'public',
          );

      test("another account's queued write is not attempted, and stays queued",
          () async {
        final attempted = <String>[];
        final service = OutboxService(
          dao: dao,
          currentUid: () => 'rider-B',
          deliverOverride: (e) async {
            attempted.add(e.id);
            return OutboxDeliveryResult.delivered;
          },
        );

        final delivered = await share(service, owner: 'rider-A');

        expect(delivered, isFalse);
        expect(attempted, isEmpty,
            reason: 'must not run under rider-B credentials');
        expect(await dao.all(), hasLength(1),
            reason: 'left for rider-A to sign back in');
      });

      test("the signed-in rider's own write is still attempted immediately",
          () async {
        final attempted = <String>[];
        final service = OutboxService(
          dao: dao,
          currentUid: () => 'rider-A',
          deliverOverride: (e) async {
            attempted.add(e.id);
            return OutboxDeliveryResult.delivered;
          },
        );

        final delivered = await share(service, owner: 'rider-A');

        expect(delivered, isTrue);
        expect(attempted, hasLength(1));
      });
    });

    test('a photo that cannot be re-encoded is skipped, not retried forever',
        () async {
      final dir = await Directory.systemTemp.createTemp('outbox_photo');
      addTearDown(() => dir.delete(recursive: true));
      final paths = [
        for (final n in ['a.jpg', 'b.heic', 'c.jpg'])
          (File('${dir.path}/$n')..writeAsBytesSync([1, 2, 3])).path,
      ];
      final repo = _PhotoRepo();
      final service = OutboxService(
          dao: dao, shareRepository: repo, currentUid: () => 'rider-A');

      final delivered = await service.enqueueShareRide(
        rideId: 'ride-heic',
        userId: 'rider-A',
        userName: 'A',
        userPhotoUrl: '',
        bikeId: 'bike-1',
        bikeName: 'Honda CBR',
        bikeType: '160cc',
        rideDate: DateTime.parse('2026-09-09T10:00:00Z'),
        distanceKm: 1,
        durationSeconds: 60,
        movingSeconds: 45,
        maxSpeedKmh: 30,
        polyline: const [],
        audience: 'followers',
        localPhotoPaths: paths,
      );

      expect(delivered, isTrue);
      expect(repo.sharedPhotoUrls, ['https://cdn/a.jpg', 'https://cdn/c.jpg']);
      expect(repo.sharedMovingSeconds, 45);
      expect(await dao.all(), isEmpty);
    });

    test('a retry after a skipped photo resumes where it stopped', () async {
      final dir = await Directory.systemTemp.createTemp('outbox_photo');
      addTearDown(() => dir.delete(recursive: true));
      final paths = [
        for (final n in ['x.heic', 'a.jpg', 'c.jpg'])
          (File('${dir.path}/$n')..writeAsBytesSync([1])).path,
      ];
      // x.heic was skipped, a.jpg landed, c.jpg timed out last time.
      await dao.enqueue(id: 'share:r', kind: OutboxKind.shareRide, payload: {
        'rideId': 'r',
        'userId': 'rider-A',
        'localPhotoPaths': paths,
        'uploadedPhotoUrls': ['https://cdn/a.jpg'],
        'nextPhotoIndex': 2,
      });
      final repo = _PhotoRepo();
      await OutboxService(
          dao: dao, shareRepository: repo, currentUid: () => 'rider-A').drain();
      expect(repo.uploads, [paths[2]], reason: 'a.jpg must not upload twice');
      expect(repo.sharedPhotoUrls, ['https://cdn/a.jpg', 'https://cdn/c.jpg']);
    });

    test('maintenance log outbox intent enqueues and round-trips correctly',
        () async {
      await dao.enqueue(
        id: 'maintenance:m-1',
        kind: OutboxKind.maintenanceLog,
        payload: {
          'uid': 'user-1',
          'log': {
            'id': 'm-1',
            'bike_id': 'bike-1',
            'service_type': 'oilChange',
            'cost': 450.0,
          },
        },
      );

      final entries = await dao.all();
      expect(entries, hasLength(1));
      expect(entries.single.kind, OutboxKind.maintenanceLog);
      expect(entries.single.payload['uid'], 'user-1');
      expect(entries.single.payload['log']['service_type'], 'oilChange');
      expect(entries.single.payload['log']['cost'], 450.0);
    });

    test('re-queuing the same id supersedes rather than duplicating', () async {
      // Sharing the same ride twice while offline must not post it twice.
      await dao.enqueue(
        id: 'share:ride-1',
        kind: OutboxKind.shareRide,
        payload: {'caption': 'first'},
      );
      await dao.enqueue(
        id: 'share:ride-1',
        kind: OutboxKind.shareRide,
        payload: {'caption': 'second'},
      );

      final entries = await dao.all();
      expect(entries, hasLength(1));
      expect(entries.single.payload['caption'], 'second');
    });

    test('due() hides an entry until its backoff has elapsed', () async {
      await dao.enqueue(id: 'a', kind: OutboxKind.shareRide, payload: {});
      expect(await dao.due(), hasLength(1));

      await dao.recordFailure(
        id: 'a',
        error: 'offline',
        nextAttemptAt: DateTime.now().add(const Duration(minutes: 5)),
      );

      expect(await dao.due(), isEmpty);
      // ...and reappears once that moment passes.
      expect(
        await dao.due(now: DateTime.now().add(const Duration(minutes: 6))),
        hasLength(1),
      );
    });

    test('recordFailure increments attempts and keeps the entry', () async {
      await dao.enqueue(id: 'a', kind: OutboxKind.shareRide, payload: {});
      for (var i = 0; i < 3; i++) {
        await dao.recordFailure(
          id: 'a',
          error: 'still offline',
          nextAttemptAt: DateTime.now().subtract(const Duration(minutes: 1)),
        );
      }

      final entry = (await dao.all()).single;
      expect(entry.attempts, 3);
      expect(entry.lastError, 'still offline');
      // Crucially still deliverable — a failed attempt must never drop the
      // rider's intent.
      expect(await dao.due(), hasLength(1));
    });

    test('a long error message is truncated rather than stored whole',
        () async {
      await dao.enqueue(id: 'a', kind: OutboxKind.shareRide, payload: {});
      await dao.recordFailure(
        id: 'a',
        error: 'x' * 5000,
        nextAttemptAt: DateTime.now(),
      );
      expect((await dao.all()).single.lastError!.length, 500);
    });

    test('due() returns oldest intent first', () async {
      // Ordering is load-bearing: ending a ride is queued before the share
      // that refers to it.
      await dao.enqueue(
          id: 'first', kind: OutboxKind.liveSessionTeardown, payload: {});
      await Future<void>.delayed(const Duration(milliseconds: 5));
      await dao.enqueue(id: 'second', kind: OutboxKind.shareRide, payload: {});

      final due = await dao.due();
      expect(due.map((e) => e.id), ['first', 'second']);
    });

    test('updatePayload rewrites in place, for resuming a partial upload',
        () async {
      await dao.enqueue(
        id: 'share:ride-1',
        kind: OutboxKind.shareRide,
        payload: {
          'localPhotoPaths': ['/a.jpg', '/b.jpg'],
          'uploadedPhotoUrls': []
        },
      );

      final entry = (await dao.all()).single;
      await dao.updatePayload(
        id: entry.id,
        payload: {
          ...entry.payload,
          'uploadedPhotoUrls': ['https://x/a.jpg']
        },
      );

      final updated = (await dao.all()).single;
      expect(updated.payload['uploadedPhotoUrls'], ['https://x/a.jpg']);
      // Untouched fields must survive the rewrite, or a retry re-uploads.
      expect(updated.payload['localPhotoPaths'], ['/a.jpg', '/b.jpg']);
    });

    test('a corrupt payload decodes to empty instead of throwing', () async {
      // Written by hand: a row like this can only come from a bad migration or
      // a truncated write, and it must not be able to crash the drain loop for
      // every other queued entry.
      await db.insert('outbox', {
        'id': 'bad',
        'kind': OutboxKind.shareRide,
        'payload': '{not json',
        'created_at': DateTime.now().toIso8601String(),
        'attempts': 0,
      });

      final entry = (await dao.all()).single;
      expect(entry.payload, isEmpty);
    });

    test('pendingCount and pendingCountOfKind report queue depth', () async {
      await dao.enqueue(id: 'a', kind: OutboxKind.shareRide, payload: {});
      await dao.enqueue(id: 'b', kind: OutboxKind.shareRide, payload: {});
      await dao
          .enqueue(id: 'c', kind: OutboxKind.liveSessionTeardown, payload: {});

      expect(await dao.pendingCount(), 3);
      expect(await dao.pendingCountOfKind(OutboxKind.shareRide), 2);

      await dao.delete('a');
      expect(await dao.pendingCount(), 2);
    });
  });

  group('OutboxService.decodePolylinePayload', () {
    test('decodes flat array format', () {
      final flat = [23.8, 90.4, 23.9, 90.5];
      final result = OutboxService.decodePolylinePayload(flat);
      expect(result, hasLength(2));
      expect(result[0].latitude, 23.8);
      expect(result[0].longitude, 90.4);
      expect(result[1].latitude, 23.9);
      expect(result[1].longitude, 90.5);
    });

    test('decodes legacy nested array format', () {
      final nested = [
        [23.8, 90.4],
        [23.9, 90.5],
      ];
      final result = OutboxService.decodePolylinePayload(nested);
      expect(result, hasLength(2));
      expect(result[0].latitude, 23.8);
      expect(result[0].longitude, 90.4);
      expect(result[1].latitude, 23.9);
      expect(result[1].longitude, 90.5);
    });

    test('handles empty or non-list payloads gracefully', () {
      expect(OutboxService.decodePolylinePayload(null), isEmpty);
      expect(OutboxService.decodePolylinePayload([]), isEmpty);
      expect(OutboxService.decodePolylinePayload('not a list'), isEmpty);
    });
  });

  group('outboxServiceProvider', () {
    test('can be overridden in a ProviderContainer without live Firebase', () {
      final fake = _FakeOutboxService();
      final container = ProviderContainer(
        overrides: [
          outboxServiceProvider.overrideWithValue(fake),
        ],
      );
      addTearDown(container.dispose);

      expect(container.read(outboxServiceProvider), same(fake));
    });
  });
}

class _FakeOutboxService extends Fake implements OutboxService {}

/// Uploads everything but a .heic (which throws FormatException, as
/// stripImageMetadata does) and records what the share was posted with.
class _PhotoRepo extends Fake implements RideShareRepository {
  final uploads = <String>[];
  List<String>? sharedPhotoUrls;
  int? sharedMovingSeconds;

  @override
  Future<String> uploadRidePhoto(String uid, String rideId, File file) async {
    if (file.path.endsWith('.heic')) {
      throw const FormatException('Unsupported image format; not uploading.');
    }
    uploads.add(file.path);
    return 'https://cdn/${file.uri.pathSegments.last}';
  }

  @override
  dynamic noSuchMethod(Invocation i) {
    if (i.memberName == #shareRide) {
      sharedPhotoUrls = i.namedArguments[#photoUrls] as List<String>;
      sharedMovingSeconds = i.namedArguments[#movingSeconds] as int?;
      return Future.value('r');
    }
    return super.noSuchMethod(i);
  }
}
