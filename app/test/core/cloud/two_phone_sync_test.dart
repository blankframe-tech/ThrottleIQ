import 'package:cloud_firestore/cloud_firestore.dart' show Timestamp;
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:fake_cloud_firestore/fake_cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'package:throttleiq/core/cloud/cloud_repository.dart';
import 'package:throttleiq/core/cloud/firestore_quota.dart';
import 'package:throttleiq/core/cloud/outbox_service.dart';
import 'package:throttleiq/core/cloud/sync_manager.dart';
import 'package:throttleiq/core/database/daos/bike_dao.dart';
import 'package:throttleiq/core/database/daos/fuel_log_dao.dart';
import 'package:throttleiq/core/database/daos/maintenance_dao.dart';
import 'package:throttleiq/core/database/daos/outbox_dao.dart';
import 'package:throttleiq/core/database/daos/ride_dao.dart';
import 'package:throttleiq/core/database/database_helper.dart';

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

class _PublishFails extends CloudRepository {
  _PublishFails(super.fs) : super.withFirestore();

  @override
  Future<void> publishDeletions(
          String uid, Map<String, List<String>> ids) async =>
      throw FirebaseException(plugin: 'cloud_firestore', code: 'unavailable');
}

/// Two phones on one account. The local database is one phone; the other
/// phone's writes are put into the fake Firestore directly.
void main() {
  sqfliteFfiInit();

  const t0 = '2026-10-22T11:00:00.000Z';
  const t1 = '2026-11-01T08:00:00.000Z';
  const t2 = '2026-11-02T08:00:00.000Z';
  const deletedRows = 'users/u1/private/deletedRows';

  late Database db;
  late FakeFirebaseFirestore fs;
  late CloudRepository repo;

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    databaseFactory = databaseFactoryFfi;
    db = await databaseFactory.openDatabase(inMemoryDatabasePath);
    await DatabaseHelper.instance.createSchemaForTesting(db);
    DatabaseHelper.overrideDatabaseForTesting(db);
    fs = FakeFirebaseFirestore();
    repo = CloudRepository.withFirestore(fs);
  });

  tearDown(() async {
    DatabaseHelper.overrideDatabaseForTesting(null);
    await db.close();
  });

  Map<String, Object?> bike(String id,
          {int active = 0,
          double metres = 1000000,
          String updatedAt = t0,
          String created = '2026-10-01T10:00:00.000',
          Map<String, Object?> extra = const {}}) =>
      {
        'id': id,
        'user_id': 'u1',
        'brand': 'Yamaha',
        'model': 'FZ',
        'is_active': active,
        'total_distance_m': metres,
        'ride_count': 10,
        'created_at': created,
        'updated_at': updatedAt,
        ...extra,
      };

  Map<String, Object?> ride(String id, {String updatedAt = t0}) => {
        'id': id,
        'user_id': 'u1',
        'bike_id': 'b1',
        'start_time': '2026-10-22T10:00:00.000Z',
        'end_time': t0,
        'distance_m': 100000.0,
        'status': 'completed',
        'created_at': '2026-10-22T10:00:00.000Z',
        'updated_at': updatedAt,
      };

  Map<String, Object?> log(String id) => {
        'id': id,
        'bike_id': 'b1',
        'service_type': 'oilChange',
        'date': '2026-10-22',
        'odometer_km': 900.0,
        'created_at': t0,
        'updated_at': t0,
      };

  Map<String, Object?> fill(String id) => {
        'id': id,
        'bike_id': 'b1',
        'filled_at': t0,
        'odometer_km': 900.0,
        'liters': 5.0,
        'total_cost': 600.0,
        'price_per_liter': 120.0,
        'created_at': t0,
        'updated_at': t0,
      };

  Future<void> insert(String table, Map<String, Object?> row) =>
      db.insert(table, {...row, 'synced': 1});

  Future<Map<String, Object?>> localBike(String id) async =>
      (await db.query('bikes', where: 'id = ?', whereArgs: [id])).single;

  Future<Set<Object?>> localIds(String table) async =>
      (await db.query(table)).map((r) => r['id']).toSet();

  SyncManager managerFor(CloudRepository repo) {
    final manager = SyncManager(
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

  group('deletions', () {
    test('this phone tells the other one, then removes the cloud docs',
        () async {
      await insert('bikes', bike('b1', active: 1));
      await insert('rides', ride('r1'));
      await insert('maintenance_logs', log('m1'));
      await insert('fuel_logs', fill('f1'));
      await fs.doc('users/u1/bikes/b1').set(bike('b1', active: 1));
      await fs.doc('users/u1/rides/r1').set(ride('r1'));
      await fs.doc('users/u1/maintenance/m1').set(log('m1'));
      await RideDao().deleteWithTombstone('r1', userId: 'u1');
      await MaintenanceDao().deleteWithTombstone(['m1'], userId: 'u1');
      await FuelLogDao().deleteWithTombstone(['f1'], userId: 'u1');

      await managerFor(repo).sync();

      final told = (await fs.doc(deletedRows).get()).data()!;
      for (final (collection, id) in [
        ('rides', 'r1'),
        ('maintenance', 'm1'),
        ('fuelLogs', 'f1'),
      ]) {
        expect((told[collection] as Map)[id], endsWith('Z'));
      }
      expect((await fs.doc('users/u1/rides/r1').get()).exists, isFalse);
      expect((await fs.doc('users/u1/maintenance/m1').get()).exists, isFalse);
      expect(await RideDao().pendingRemoteDeletions('u1'), isEmpty);
      final cloudBike = (await fs.doc('users/u1/bikes/b1').get()).data()!;
      expect(cloudBike['total_distance_m'], 900000);
    });

    test('a ride deleted elsewhere leaves without coming off the bike twice',
        () async {
      await insert('bikes', bike('b1', active: 1));
      await insert('rides', ride('r1'));
      await insert('rides', ride('r2'));
      await insert('maintenance_logs', log('m1'));
      await insert('maintenance_logs', log('m2'));
      await insert('fuel_logs', fill('f1'));
      await fs
          .doc('users/u1/bikes/b1')
          .set(bike('b1', active: 1, metres: 900000, updatedAt: t1));
      await fs.doc(deletedRows).set({
        'rides': {'r1': t1},
        'maintenance': {'m1': t1},
        'fuelLogs': {'f1': t1},
      });

      await managerFor(repo).sync();

      expect(await localIds('rides'), {'r2'});
      expect(await localIds('maintenance_logs'), {'m2'});
      expect(await localIds('fuel_logs'), isEmpty);
      expect((await localBike('b1'))['total_distance_m'], 900000);
      final cloudBike = (await fs.doc('users/u1/bikes/b1').get()).data()!;
      expect(cloudBike['total_distance_m'], 900000);
      // The other phone's time is kept, not replaced by this phone's.
      final told = (await fs.doc(deletedRows).get()).data()!;
      expect(told['rides'], {'r1': t1});
    });

    test('a pass that only pulls bikes still applies deletions', () async {
      await insert('bikes', bike('b1', active: 1));
      await insert('rides', ride('r1'));
      await fs.doc('users/u1/bikes/b1').set(bike('b1', active: 1));
      final manager = managerFor(repo);
      await manager.sync();

      await fs.doc(deletedRows).set({
        'rides': {'r1': t1}
      });
      await fs.doc('users/u1/bikes/b1').set({
        ...bike('b1', active: 1, metres: 900000, updatedAt: t1),
        'syncedAt': Timestamp.now(),
      });
      await manager.sync();

      expect((await localBike('b1'))['total_distance_m'], 900000);
      expect(await localIds('rides'), isEmpty);
    });

    test('a row edited after the deletion, or still recording, stays',
        () async {
      await insert('bikes', bike('b1'));
      await insert('rides', ride('edited', updatedAt: t2));
      await insert('rides', {...ride('live'), 'status': 'active'});
      await insert('rides', {...ride('theirs'), 'user_id': 'u2'});
      await fs.doc(deletedRows).set({
        'rides': {'edited': t1, 'live': t1, 'theirs': t1, 'bad': 7}
      });

      expect(await repo.applyRemoteDeletions('u1'), isFalse);
      expect(await localIds('rides'), {'edited', 'live', 'theirs'});
    });

    test('a receipt another log may still use is not deleted', () async {
      await insert('bikes', bike('b1'));
      await insert('maintenance_logs', {...log('m1'), 'receipt_id': 'rc1'});
      await fs.doc(deletedRows).set({
        'maintenance': {'m1': t1}
      });

      expect(await repo.applyRemoteDeletions('u1'), isTrue);
      expect(await OutboxDao().all(), isEmpty);
    });

    test('nothing is marked done until the other phones can be told', () async {
      await insert('bikes', bike('b1', active: 1));
      await insert('rides', ride('r1'));
      await RideDao().deleteWithTombstone('r1', userId: 'u1');

      await managerFor(_PublishFails(fs)).sync();

      expect(await RideDao().pendingRemoteDeletions('u1'), ['r1']);
      // Nor does the bike's lower total go ahead of the news.
      expect((await fs.doc('users/u1/bikes/b1').get()).exists, isFalse);
      expect((await localBike('b1'))['synced'], 0);
    });

    test('a ride deleted here comes off a total the other phone raised since',
        () async {
      await insert('bikes', bike('b1', active: 1));
      await insert('rides', ride('r1'));
      await fs.doc('users/u1/rides/r1').set(ride('r1'));
      await RideDao().deleteWithTombstone('r1', userId: 'u1');
      // The other phone rode 5 km after that and synced first.
      await fs.doc('users/u1/bikes/b1').set({
        ...bike('b1',
            active: 1, metres: 1005000, updatedAt: '2099-01-01T00:00:00.000Z'),
        'ride_count': 11,
      });

      await managerFor(repo).sync();

      final cloudBike = (await fs.doc('users/u1/bikes/b1').get()).data()!;
      expect(cloudBike['total_distance_m'], 905000);
      expect(cloudBike['ride_count'], 10);
      expect((await localBike('b1'))['total_distance_m'], 905000);

      // Told again, as the other phone does after removing its copy.
      await fs.doc('users/u1/rides/r1').set(ride('r1'));
      await db.update('deleted_rides', {'synced': 0});
      await db.update('bikes', {'updated_at': t0});
      await repo.publishDeletions('u1', {
        'rides': ['r1']
      });
      expect(
          (await fs.doc('users/u1/bikes/b1').get()).data()!['total_distance_m'],
          905000);
    });

    test('a ride deleted elsewhere comes off a bike with unsynced changes',
        () async {
      await insert('bikes', bike('b1', active: 1));
      await insert('rides', ride('r1'));
      await db.update('bikes', {'synced': 0, 'total_distance_m': 1005000.0});
      await fs
          .doc('users/u1/bikes/b1')
          .set(bike('b1', active: 1, metres: 900000, updatedAt: t1));
      await fs.doc(deletedRows).set({
        'rides': {'r1': t1}
      });

      await managerFor(repo).sync();

      expect((await localBike('b1'))['total_distance_m'], 905000);
      expect(
          (await fs.doc('users/u1/bikes/b1').get()).data()!['total_distance_m'],
          905000);
    });

    test('rows deleted before build 54 are announced once', () async {
      await insert('bikes', bike('b1', active: 1));
      for (final (table, id) in [
        ('deleted_rides', 'r1'),
        ('deleted_maintenance_logs', 'm1'),
        ('deleted_fuel_logs', 'f1'),
      ]) {
        await insert(table, {'id': id, 'user_id': 'u1', 'deleted_at': t0});
      }
      await insert(
          'deleted_rides', {'id': 'theirs', 'user_id': 'u2', 'deleted_at': t0});
      final manager = managerFor(repo);
      await manager.sync();

      expect((await fs.doc(deletedRows).get()).data(), {
        'oldRides': {'r1': t0},
        'maintenance': {'m1': t0},
        'fuelLogs': {'f1': t0},
      });

      await fs.doc(deletedRows).delete();
      await manager.sync();
      expect((await fs.doc(deletedRows).get()).exists, isFalse);
    });

    test('an old ride deletion leaves the bike total alone', () async {
      await insert('bikes', bike('b1', active: 1, metres: 900000));
      await insert('rides', ride('r1'));
      await db.update('bikes', {'synced': 0, 'total_distance_m': 905000.0});
      await fs.doc(deletedRows).set({
        'oldRides': {'r1': t1}
      });

      await managerFor(repo).sync();

      expect(await localIds('rides'), isEmpty);
      expect((await localBike('b1'))['total_distance_m'], 905000);
      // Not listed again as a new deletion, which would lower totals.
      expect((await fs.doc(deletedRows).get()).data()!.keys, ['oldRides']);
    });

    test("a deleted bike's fill-ups are not announced, a single one is",
        () async {
      await insert('bikes', bike('b1', active: 1));
      await insert('bikes', bike('b2'));
      await insert('fuel_logs', fill('f1'));
      await insert('fuel_logs', {...fill('f2'), 'bike_id': 'b2'});
      await fs.doc('users/u1/fuelLogs/f1').set(fill('f1'));
      await BikeDao().delete('b1');
      await FuelLogDao().deleteWithTombstone(['f2'], userId: 'u1');

      await managerFor(repo).sync();

      final told = (await fs.doc(deletedRows).get()).data()!;
      expect((told['fuelLogs'] as Map).keys, ['f2']);
      expect((told['bikes'] as Map).keys, ['b1']);
      expect((await fs.doc('users/u1/fuelLogs/f1').get()).exists, isFalse);
    });
  });

  group('a bike deleted on the other phone', () {
    setUp(() async {
      await insert('bikes', bike('b1', active: 1));
      await insert('bikes', bike('b2'));
      await insert('rides', ride('r1'));
      await insert('maintenance_logs', log('m1'));
      await insert('fuel_logs', fill('f1'));
      await fs.doc(deletedRows).set({
        'bikes': {'b1': t1}
      });
      await fs.doc('users/u1/bikes/b2').set(bike('b2'));
    });

    test('goes here too, with its rides and logs', () async {
      await managerFor(repo).sync();

      expect(await localIds('bikes'), {'b2'});
      expect((await localBike('b2'))['is_active'], 1);
      expect(await localIds('rides'), isEmpty);
      expect(await localIds('maintenance_logs'), isEmpty);
      expect(await localIds('fuel_logs'), isEmpty);
      final told = (await fs.doc(deletedRows).get()).data()!;
      expect(told, {
        'bikes': {'b1': t1}
      });
    });

    for (final (what, change) in <(String, Future<void> Function())>[
      ('a later ride', () => insert('rides', ride('r2', updatedAt: t2))),
      ('a ride not uploaded', () => db.insert('rides', ride('r2'))),
      (
        'a later fill-up',
        () => insert('fuel_logs', {...fill('f2'), 'updated_at': t2})
      ),
      (
        'a later note',
        () => insert('bike_notes', {
              'id': 'n1',
              'bike_id': 'b1',
              'user_id': 'u1',
              'text': 'x',
              'kind': 'note',
              'created_at': t2,
              'updated_at': t2,
            })
      ),
      (
        'a later edit',
        () => db.update('bikes', {'updated_at': t2}, where: "id = 'b1'")
      ),
    ]) {
      test('stays and is backed up again when it has $what', () async {
        await change();
        await managerFor(repo).sync();

        expect(await localIds('bikes'), {'b1', 'b2'});
        expect(await localIds('rides'), contains('r1'));
        for (final path in [
          'bikes/b1',
          'rides/r1',
          'maintenance/m1',
          'fuelLogs/f1'
        ]) {
          expect((await fs.doc('users/u1/$path').get()).exists, isTrue,
              reason: path);
        }
        expect(((await fs.doc(deletedRows).get()).data()!['bikes'] as Map),
            isEmpty);
      });
    }

    test('stays while a ride on it is being recorded', () async {
      await db.insert('rides', {
        ...ride('live'),
        'status': 'active',
        'start_time': DateTime.now().toUtc().toIso8601String(),
      });
      await repo.applyRemoteDeletions('u1');
      expect(await localIds('bikes'), {'b1', 'b2'});
    });

    test('goes even with a recording cut off long ago', () async {
      await db.insert('rides', {...ride('cut'), 'status': 'active'});
      await repo.applyRemoteDeletions('u1');
      expect(await localIds('bikes'), {'b2'});
    });

    test("another account's bike on this phone is left alone", () async {
      await db.update('bikes', {'user_id': 'u2'}, where: "id = 'b1'");
      expect(await repo.applyRemoteDeletions('u1'), isFalse);
      expect(await localIds('bikes'), {'b1', 'b2'});
    });
  });

  group('bikes', () {
    test('unarchiving on the other phone reaches this one', () async {
      await insert(
          'bikes',
          bike('b1', extra: {
            'archived': 1,
            'archived_at': '2026-10-23T10:00:00.000'
          }));
      await fs.doc('users/u1/bikes/b1').set(CloudRepository.bikePayload(bike(
          'b1',
          updatedAt: t1,
          extra: {'archived': 0, 'archived_at': null})));

      await repo.downloadBikes('u1');

      final row = await localBike('b1');
      expect(row['archived'], 0);
      expect(row['archived_at'], isNull);
    });

    for (final extra in [
      {'archived': 1, 'archived_at': t1},
      {'hibernated_at': t1},
    ]) {
      test('${extra.keys.first} on the active bike hands active over',
          () async {
        await insert('bikes', bike('x', active: 1));
        await insert('bikes', bike('y'));
        await insert('bikes', bike('z', created: '2026-10-05T10:00:00.000'));
        await fs
            .doc('users/u1/bikes/x')
            .set(bike('x', updatedAt: t1, extra: extra));

        expect((await repo.downloadBikes('u1')).pulledAny, isTrue);

        expect((await localBike('x'))['is_active'], 0);
        expect((await localBike('y'))['is_active'], 0);
        expect((await localBike('z'))['is_active'], 1);
      });
    }

    test("this phone's own active bike is left alone", () async {
      await insert('bikes', bike('x', active: 1));
      await insert('bikes', bike('y', created: '2026-10-05T10:00:00.000'));
      expect((await repo.downloadBikes('u1')).pulledAny, isFalse);
      expect((await localBike('x'))['is_active'], 1);
    });

    test('a new phone takes the active bike that was ridden last', () async {
      await fs.doc('users/u1/bikes/a').set(
          bike('a', active: 1, extra: {'last_ride_at': '2026-10-02T10:00:00'}));
      await fs.doc('users/u1/bikes/b').set(
          bike('b', active: 1, extra: {'last_ride_at': '2026-10-20T10:00:00'}));
      await fs.doc('users/u1/bikes/c').set(bike('c', active: 1));

      await repo.downloadBikes('u1');

      final active = await db.query('bikes', where: 'is_active = 1');
      expect(active.map((r) => r['id']), ['b']);
    });
  });

  group('maintenance settings backup', () {
    const doc = 'users/u1/private/maintenanceSettings_b1';

    Map<String, Object?> check(String type, double km) =>
        {'service_type': type, 'interval_km': km, 'is_enabled': 1};
    Map<String, Object?> paper(String kind) =>
        {'kind': kind, 'expires_on': '2027-01-01', 'notes': null};

    late OutboxService outbox;

    setUp(() async {
      outbox = OutboxService(
          firestore: fs, currentUid: () => 'u1', quota: FirestoreQuota());
      await insert('bikes', bike('b1', active: 1));
      await db.insert('bike_maintenance_configs',
          {'bike_id': 'b1', ...check('oilChange', 3000)});
      await db.insert('bike_maintenance_profiles', {
        'bike_id': 'b1',
        'template_id': 'commuter',
        'onboarded_at': t0,
      });
      await fs.doc(doc).set({
        'configs': [check('oilChange', 2500), check('custom:a', 700)],
        'paperwork': [paper('insurance'), paper('fitness')],
      });
    });
    tearDown(() => outbox.dispose());

    Future<(Map<Object?, Object?>, List<Object?>)> cloud() async {
      final data = (await fs.doc(doc).get()).data()!;
      return (
        {
          for (final c in data['configs'] as List)
            (c as Map)['service_type']: c['interval_km']
        },
        [for (final p in data['paperwork'] as List) (p as Map)['kind']],
      );
    }

    test("keeps the other phone's checks and papers", () async {
      await outbox.enqueueMaintenanceSettings(
          uid: 'u1', bikeId: 'b1', attemptNow: false);
      await outbox.drain();

      final (configs, papers) = await cloud();
      expect(configs, {'oilChange': 3000, 'custom:a': 700});
      expect(papers, ['insurance', 'fitness']);
    });

    test('a check or paper removed here stays removed', () async {
      for (final removed in ['custom:a', 'insurance', null]) {
        await outbox.enqueueMaintenanceSettings(
            uid: 'u1', bikeId: 'b1', removed: removed, attemptNow: false);
      }
      await outbox.drain();

      expect(await OutboxDao().all(), isEmpty);
      final (configs, papers) = await cloud();
      expect(configs, {'oilChange': 3000});
      expect(papers, ['fitness']);
    });
  });
}
