import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:fake_cloud_firestore/fake_cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'package:throttleiq/core/cloud/cloud_repository.dart';
import 'package:throttleiq/core/cloud/firestore_quota.dart';
import 'package:throttleiq/core/cloud/outbox_service.dart';
import 'package:throttleiq/core/cloud/pull_watermark.dart';
import 'package:throttleiq/core/cloud/sync_manager.dart';
import 'package:throttleiq/core/database/daos/bike_dao.dart';
import 'package:throttleiq/core/database/daos/outbox_dao.dart';
import 'package:throttleiq/core/database/daos/ride_dao.dart';
import 'package:throttleiq/core/database/database_helper.dart';
import 'package:throttleiq/features/garage/presentation/providers/garage_provider.dart';
import 'package:throttleiq/features/ride/presentation/providers/ride_recording_provider.dart';

class _Wifi extends Fake implements Connectivity {
  @override
  Future<List<ConnectivityResult>> checkConnectivity() async =>
      [ConnectivityResult.wifi];

  @override
  Stream<List<ConnectivityResult>> get onConnectivityChanged =>
      const Stream.empty();
}

class _User extends Fake implements User {
  @override
  String get uid => 'u1';
}

class _Auth extends Fake implements FirebaseAuth {
  @override
  User? get currentUser => _User();

  @override
  Stream<User?> authStateChanges() => const Stream.empty();
}

class _Ref extends Fake implements Ref<Object?> {
  final invalidated = <ProviderOrFamily>[];

  @override
  T read<T>(ProviderListenable<T> provider) => const RideRecordingState() as T;

  @override
  void invalidate(ProviderOrFamily provider) => invalidated.add(provider);
}

/// The deployed rules don't have `bikeNotes` yet.
class _NotesDenied extends CloudRepository {
  _NotesDenied(super.fs) : super.withFirestore();

  @override
  Future<PullResult> downloadBikeNotes(String uid, {DateTime? since}) async =>
      throw FirebaseException(
          plugin: 'cloud_firestore', code: 'permission-denied');
}

void main() {
  sqfliteFfiInit();

  late Database db;
  late FakeFirebaseFirestore fs;

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    databaseFactory = databaseFactoryFfi;
    db = await databaseFactory.openDatabase(inMemoryDatabasePath);
    await DatabaseHelper.instance.createSchemaForTesting(db);
    DatabaseHelper.overrideDatabaseForTesting(db);
    fs = FakeFirebaseFirestore();
  });

  tearDown(() async {
    DatabaseHelper.overrideDatabaseForTesting(null);
    await db.close();
  });

  Map<String, Object?> bike(String id, String uid, {int active = 0}) => {
        'id': id,
        'user_id': uid,
        'brand': 'Yamaha',
        'model': 'FZ',
        'is_active': active,
        'total_distance_m': 0.0,
        'ride_count': 0,
        'created_at': '2026-10-22T10:00:00.000',
      };

  Map<String, Object?> ride(String id, String bikeId) => {
        'id': id,
        'user_id': 'u1',
        'bike_id': bikeId,
        'start_time': '2026-10-22T10:00:00.000',
        'end_time': '2026-10-22T11:00:00.000',
        'status': 'completed',
        'created_at': '2026-10-22T10:00:00.000',
      };

  test('a denied bikeNotes pull does not stop the ride upload', () async {
    await fs.doc('users/u1/bikes/b1').set(bike('b1', 'u1'));
    await db.insert('rides', ride('r1', 'b1'));
    final ref = _Ref();
    final manager = SyncManager(
      ref: ref,
      outbox: OutboxService(currentUid: () => 'u1'),
      connectivity: _Wifi(),
      auth: _Auth(),
      quota: FirestoreQuota(),
      quotaProbe: () async {},
      cloudRepository: _NotesDenied(fs),
    );
    addTearDown(manager.dispose);

    await manager.sync();

    expect(manager.status, SyncStatus.success);
    expect((await fs.doc('users/u1/rides/r1').get()).exists, isTrue);
    expect(ref.invalidated, contains(garageProvider));
  });

  SyncManager managerFor(CloudRepository repo) {
    final manager = SyncManager(
      ref: _Ref(),
      outbox: OutboxService(currentUid: () => 'u1'),
      connectivity: _Wifi(),
      auth: _Auth(),
      quota: FirestoreQuota(),
      quotaProbe: () async {},
      cloudRepository: repo,
    );
    addTearDown(manager.dispose);
    return manager;
  }

  test('a second pass soon after pulls only the bikes again', () async {
    final manager = managerFor(CloudRepository.withFirestore(fs));
    await manager.sync();
    await fs.doc('users/u1/bikes/b2').set(bike('b2', 'u1'));
    await fs.doc('users/u1/rides/r2').set(ride('r2', 'b2'));
    await manager.sync();

    // Bikes every pass: a stale bike doc would overwrite another phone's.
    expect(await db.query('bikes'), hasLength(1));
    expect(await db.query('rides'), isEmpty);
  });

  test('in the background, a second pass soon after downloads nothing',
      () async {
    final manager = managerFor(CloudRepository.withFirestore(fs))
      ..appVisible = false;
    await manager.sync();
    await fs.doc('users/u1/bikes/b2').set(bike('b2', 'u1'));
    await manager.sync();

    expect(await db.query('bikes'), isEmpty);
  });

  test('a failed pull is asked for again on the next pass', () async {
    final manager = managerFor(_NotesDenied(fs));
    await manager.sync();
    await fs.doc('users/u1/bikes/b2').set(bike('b2', 'u1'));
    await fs.doc('users/u1/rides/r2').set(ride('r2', 'b2'));
    await manager.sync();

    expect(await db.query('rides'), hasLength(1));
  });

  test("a deleted bike's rides and service logs are not restored", () async {
    final repo = CloudRepository.withFirestore(fs);
    await db.insert('bikes', bike('b1', 'u1'));
    await BikeDao().delete('b1');
    await fs.doc('users/u1/rides/r1').set(ride('r1', 'b1'));
    await fs
        .doc('users/u1/maintenance/m1')
        .set({'id': 'm1', 'bike_id': 'b1', 'type': 'oil'});

    await repo.downloadRides('u1');
    await repo.downloadMaintenance('u1');
    expect(await db.query('rides'), isEmpty);
    expect(await db.query('maintenance_logs'), isEmpty);

    await repo.deleteBikeRemote('u1', 'b1');
    expect((await fs.collection('users/u1/maintenance').get()).docs, isEmpty);
    expect((await fs.collection('users/u1/rides').get()).docs, isEmpty);
  });

  test("a bike tombstone waits for its owner's account", () async {
    await db.insert('bikes', bike('b1', 'u1'));
    await BikeDao().delete('b1');

    expect(await BikeDao().pendingRemoteDeletions('u2'), isEmpty);
    expect(await BikeDao().pendingRemoteDeletions('u1'), ['b1']);
  });

  test('v35 adds the tombstone owner to an existing database', () async {
    await db.execute('DROP TABLE deleted_bikes');
    await db.execute('CREATE TABLE deleted_bikes (id TEXT PRIMARY KEY, '
        'deleted_at TEXT NOT NULL, synced INTEGER NOT NULL DEFAULT 0)');
    await db.insert('deleted_bikes', {'id': 'old', 'deleted_at': 'x'});

    await DatabaseHelper.instance.upgradeSchemaForTesting(db, 34, 35);

    expect(await BikeDao().pendingRemoteDeletions('u1'), ['old']);
  });

  test("another account's active bike doesn't leave a restore without one",
      () async {
    await db.insert('bikes', bike('theirs', 'u2', active: 1));
    await fs.doc('users/u1/bikes/mine').set(bike('mine', 'u1', active: 1));

    await CloudRepository.withFirestore(fs).downloadBikes('u1');

    final row = await db.query('bikes', where: 'id = ?', whereArgs: ['mine']);
    expect(row.single['is_active'], 1);
  });

  test('deleting a ride or its bike drops the queued share', () async {
    await db.insert('bikes', bike('b1', 'u1'));
    await db.insert('rides', ride('r1', 'b1'));
    await db.insert('rides', ride('r2', 'b1'));
    for (final id in ['r1', 'r2']) {
      await OutboxDao().enqueue(
          id: 'share:$id', kind: 'shareRide', payload: {'userId': 'u1'});
    }

    await RideDao().deleteWithTombstone('r1', userId: 'u1');
    expect((await OutboxDao().all()).map((e) => e.id), ['share:r2']);
    await BikeDao().delete('b1');
    expect(await OutboxDao().all(), isEmpty);
  });

  test('a delivery leaves a newer intent queued under the same id', () async {
    final dao = OutboxDao();
    Future<void> enqueue(String caption) => dao.enqueue(
        id: 'share:r1',
        kind: 'shareRide',
        payload: {'userId': 'u1', 'caption': caption});
    var requeue = true;
    final outbox = OutboxService(
      currentUid: () => 'u1',
      quota: FirestoreQuota(),
      deliverOverride: (entry) async {
        if (requeue) {
          requeue = false;
          await enqueue('new');
        }
        return OutboxDeliveryResult.delivered;
      },
    );
    await enqueue('old');

    await outbox.drain();

    expect((await dao.all()).single.payload['caption'], 'new');
    await outbox.drain();
    expect(await dao.all(), isEmpty);
  });
}
