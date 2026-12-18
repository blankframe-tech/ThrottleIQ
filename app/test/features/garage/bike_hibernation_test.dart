@Timeout(Duration(seconds: 30))
library;

import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'package:throttleiq/core/cloud/cloud_repository.dart';
import 'package:throttleiq/core/database/daos/bike_dao.dart';
import 'package:throttleiq/core/database/database_helper.dart';
import 'package:throttleiq/features/garage/data/models/bike_model.dart';
import 'package:throttleiq/features/garage/domain/entities/bike_entity.dart';
import 'package:throttleiq/features/garage/domain/hibernation.dart';
import 'package:throttleiq/features/garage/presentation/screens/garage_screen.dart';
import 'package:throttleiq/features/maintenance/domain/calculators/maintenance_forecast.dart';
import 'package:throttleiq/features/maintenance/domain/entities/maintenance_entity.dart';
import 'package:throttleiq/l10n/app_localizations.dart';

/// Bike hibernation (#304): the paused-clock maths, the DAO, sync payloads
/// and the garage section.
void main() {
  group('pausedDaysSince', () {
    final anchor = DateTime(2026, 3, 1);
    Nap nap(DateTime from, DateTime to) => (from: from, to: to);

    test('no naps, nothing paused', () {
      expect(pausedDaysSince(anchor, const []), 0);
    });

    test('a nap after the anchor counts whole', () {
      expect(
          pausedDaysSince(
              anchor, [nap(DateTime(2026, 4, 1), DateTime(2026, 5, 1))]),
          30);
    });

    test('a nap before the anchor does not count', () {
      expect(
          pausedDaysSince(
              anchor, [nap(DateTime(2026, 1, 1), DateTime(2026, 2, 1))]),
          0);
    });

    test('a nap spanning the anchor counts from the anchor', () {
      expect(
          pausedDaysSince(
              anchor, [nap(DateTime(2026, 2, 20), DateTime(2026, 3, 11))]),
          10);
    });

    test('several naps add up', () {
      expect(
          pausedDaysSince(anchor, [
            nap(DateTime(2026, 3, 2), DateTime(2026, 3, 12)),
            nap(DateTime(2026, 4, 1), DateTime(2026, 4, 6)),
          ]),
          15);
    });

    test('encode/decode round trip; junk reads as no naps', () {
      final naps = [nap(DateTime(2026, 3, 2), DateTime(2026, 3, 12))];
      expect(decodeNaps(encodeNaps(naps)), naps);
      expect(decodeNaps('not json'), isEmpty);
      expect(decodeNaps(null), isEmpty);
    });
  });

  group('forecast with naps', () {
    final now = DateTime(2026, 9, 1);
    const config = MaintenanceConfigEntity(
      bikeId: 'b',
      serviceType: ServiceType.brakeFluid,
      intervalKm: 1000,
      intervalDays: 180,
    );
    final log = MaintenanceEntity(
      id: 'l',
      bikeId: 'b',
      serviceType: ServiceType.brakeFluid,
      date: DateTime(2026, 2, 1),
      odometerKm: 5000,
      createdAt: DateTime(2026, 2, 1),
    );
    ForecastInput input(double km, List<Nap> naps) =>
        ForecastInput(currentOdometerKm: km, now: now, naps: naps);

    test('awake all along: the time limit has run out', () {
      final f = forecastOne(config, [log], input(5100, const []));
      expect(f.status, ReminderStatus.overdue);
    });

    test('a 90-day nap pushes the time limit 90 days on', () {
      final naps = [(from: DateTime(2026, 4, 1), to: DateTime(2026, 6, 30))];
      final plain = forecastOne(config, [log], input(5100, const []));
      final paused = forecastOne(config, [log], input(5100, naps));
      expect(paused.daysLeft! - plain.daysLeft!, 90);
      expect(paused.status, isNot(ReminderStatus.overdue));
    });

    test('km limits ignore naps', () {
      final naps = [(from: DateTime(2026, 4, 1), to: DateTime(2026, 6, 30))];
      final f = forecastOne(config, [log], input(6200, naps));
      expect(f.kmLeft, -200);
      expect(f.status, ReminderStatus.overdue);
    });
  });

  group('BikeDao.setHibernated', () {
    sqfliteFfiInit();
    late Database db;
    final dao = BikeDao();

    setUp(() async {
      databaseFactory = databaseFactoryFfi;
      db = await databaseFactory.openDatabase(inMemoryDatabasePath);
      await DatabaseHelper.instance.createSchemaForTesting(db);
      DatabaseHelper.overrideDatabaseForTesting(db);
    });

    tearDown(() async {
      DatabaseHelper.overrideDatabaseForTesting(null);
      await db.close();
    });

    Future<void> seed(String id,
            {bool active = false,
            String created = '2026-01-01T00:00:00.000'}) =>
        db.insert('bikes', {
          'id': id,
          'user_id': 'alice',
          'brand': 'Yamaha',
          'model': 'RX-S',
          'image_path': '/p/$id.jpg',
          'is_active': active ? 1 : 0,
          'total_distance_m': 12000.0,
          'ride_count': 3,
          'odometer_km': 40000.0,
          'synced': 1,
          'created_at': created,
        });
    Future<Map<String, Object?>> row(String id) async =>
        (await db.query('bikes', where: 'id = ?', whereArgs: [id])).first;

    test('hibernating keeps the bike whole, hides it and hands off active',
        () async {
      await seed('rxs', active: true);
      await seed('fz', created: '2025-01-01T00:00:00.000');

      await dao.setHibernated('rxs', true, now: DateTime(2026, 4, 1));

      final r = await row('rxs');
      expect(r['hibernated_at'], DateTime(2026, 4, 1).toIso8601String());
      expect(r['is_active'], 0);
      expect(r['synced'], 0);
      expect(r['image_path'], '/p/rxs.jpg');
      expect(r['total_distance_m'], 12000.0);
      expect(r['odometer_km'], 40000.0);
      expect((await row('fz'))['is_active'], 1);
      // Reminders, the home widget and pickers read this list.
      expect((await dao.getAllForUser('alice')).map((b) => b['id']), ['fz']);
      expect(
          (await dao.getAllForUser('alice', includeHibernated: true))
              .map((b) => b['id']),
          containsAll(['fz', 'rxs']));
      expect(await dao.getAllForUser('alice', includeArchived: true),
          hasLength(2));
    });

    test('waking records the nap, and takes active when none is', () async {
      await seed('rxs', active: true);
      await dao.setHibernated('rxs', true, now: DateTime(2026, 4, 1));
      await dao.setHibernated('rxs', false, now: DateTime(2026, 6, 30));

      final bike = BikeModel.fromMap(await row('rxs'));
      expect(bike.isHibernated, isFalse);
      expect(bike.isActive, isTrue);
      expect(bike.hibernationPeriods,
          [(from: DateTime(2026, 4, 1), to: DateTime(2026, 6, 30))]);
    });

    test('waking does not steal active from another bike', () async {
      await seed('rxs');
      await seed('fz', active: true);
      await dao.setHibernated('rxs', true);
      await dao.setHibernated('rxs', false);
      expect((await row('rxs'))['is_active'], 0);
      expect((await row('fz'))['is_active'], 1);
    });

    test('archiving the active bike never hands active to a hibernated one',
        () async {
      await seed('a', active: true);
      await seed('sleepy');
      await dao.setHibernated('sleepy', true);
      await dao.setArchived('a', true);
      expect((await row('sleepy'))['is_active'], 0);
    });

    test('hibernating twice keeps the first start', () async {
      await seed('rxs');
      await dao.setHibernated('rxs', true, now: DateTime(2026, 4, 1));
      await dao.setHibernated('rxs', true, now: DateTime(2026, 5, 1));
      expect((await row('rxs'))['hibernated_at'],
          DateTime(2026, 4, 1).toIso8601String());
    });
  });

  group('v30 migration', () {
    test('29 → 30 adds the hibernation columns, re-runnable', () async {
      sqfliteFfiInit();
      databaseFactory = databaseFactoryFfi;
      final db = await databaseFactory.openDatabase(inMemoryDatabasePath);
      await db.execute('CREATE TABLE bikes (id TEXT PRIMARY KEY, '
          'archived INTEGER NOT NULL DEFAULT 0)');
      await db.insert('bikes', {'id': 'b'});
      await DatabaseHelper.instance.upgradeSchemaForTesting(db, 29, 30);
      await DatabaseHelper.instance.upgradeSchemaForTesting(db, 29, 30);
      final row = (await db.query('bikes')).single;
      expect(row.containsKey('hibernated_at'), isTrue);
      expect(row['hibernated_at'], isNull);
      expect(row.containsKey('hibernation_periods'), isTrue);
      expect(DatabaseHelper.schemaVersion, greaterThanOrEqualTo(30));
      await db.close();
    });
  });

  group('sync', () {
    test('bikePayload sends hibernation fields only when set', () {
      final awake = CloudRepository.bikePayload(
          {'id': 'b', 'hibernated_at': null, 'hibernation_periods': null});
      expect(awake.containsKey('hibernated_at'), isFalse);
      expect(awake.containsKey('hibernation_periods'), isFalse);
      final asleep = CloudRepository.bikePayload({
        'id': 'b',
        'hibernated_at': '2026-04-01',
        'hibernation_periods': '[]'
      });
      expect(asleep['hibernated_at'], '2026-04-01');
      expect(asleep['hibernation_periods'], '[]');
    });

    test('a doc without hibernated_at wakes the local bike', () {
      final row = CloudRepository.bikeOverwriteRow(
          {'id': 'b', 'brand': 'Yamaha'}, {'id', 'brand', 'hibernated_at'});
      expect(row.containsKey('hibernated_at'), isTrue);
      expect(row['hibernated_at'], isNull);
    });
  });

  testWidgets('hibernated section lists bikes with a wake button',
      (tester) async {
    final bike = BikeEntity(
      id: 'rxs',
      userId: 'u',
      brand: 'Yamaha',
      model: 'RX-S',
      hibernatedAt: DateTime(2026, 4, 1),
      createdAt: DateTime(2026, 1, 1),
    );
    await tester.pumpWidget(ProviderScope(
      child: MaterialApp(
        localizationsDelegates: const [
          AppLocalizations.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        supportedLocales: const [Locale('en'), Locale('bn')],
        home: Scaffold(body: HibernatedBikesSection(bikes: [bike])),
      ),
    ));
    expect(find.text('Hibernated bikes (1)'), findsOneWidget);
    expect(find.byKey(const Key('wake-rxs')), findsNothing);
    await tester.tap(find.byKey(const Key('hibernated-bikes-section')));
    await tester.pumpAndSettle();
    expect(find.text('Yamaha RX-S'), findsOneWidget);
    expect(find.byKey(const Key('wake-rxs')), findsOneWidget);
  });
}
