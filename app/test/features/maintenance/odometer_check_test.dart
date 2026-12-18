@Timeout(Duration(seconds: 30))
library;

import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'package:throttleiq/core/database/daos/bike_dao.dart';
import 'package:throttleiq/core/database/database_helper.dart';
import 'package:throttleiq/features/garage/domain/entities/bike_entity.dart';
import 'package:throttleiq/features/garage/presentation/providers/garage_provider.dart';
import 'package:throttleiq/features/maintenance/domain/calculators/maintenance_forecast.dart';
import 'package:throttleiq/features/maintenance/presentation/widgets/odometer_check_sheet.dart';
import 'package:throttleiq/l10n/app_localizations.dart';

/// Odometer check (#310, issues §95.9 / §108.1).
final _now = DateTime(2026, 12, 19, 12);

BikeEntity _bike({
  double? odometerKm = 12000,
  DateTime? confirmedAt,
  DateTime? createdAt,
  bool archived = false,
}) =>
    BikeEntity(
      id: 'b1',
      userId: 'u1',
      brand: 'Bajaj',
      model: 'Pulsar 150',
      totalDistanceM: 430000,
      odometerKm: odometerKm,
      odometerConfirmedAt: confirmedAt,
      isArchived: archived,
      createdAt: createdAt ?? _now.subtract(const Duration(days: 30)),
    );

class _Garage extends GarageNotifier {
  final confirmed = <String>[];

  @override
  Future<List<BikeEntity>> build() async => [_bike()];

  @override
  Future<void> confirmOdometer(String bikeId, {DateTime? at}) async =>
      confirmed.add(bikeId);
}

Future<BuildContext> _pump(WidgetTester tester, _Garage garage) async {
  tester.view.physicalSize = const Size(1200, 3000);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  late BuildContext ctx;
  await tester.pumpWidget(ProviderScope(
    overrides: [garageProvider.overrideWith(() => garage)],
    child: MaterialApp(
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: const [Locale('en')],
      home: Scaffold(body: Builder(builder: (c) {
        ctx = c;
        return const SizedBox.shrink();
      })),
    ),
  ));
  return ctx;
}

void main() {
  group('needsOdometerCheck', () {
    test('false without a reading', () {
      expect(needsOdometerCheck(_bike(odometerKm: null), _now), isFalse);
    });

    test('false when confirmed under 7 days ago', () {
      final b = _bike(confirmedAt: _now.subtract(const Duration(days: 6)));
      expect(needsOdometerCheck(b, _now), isFalse);
    });

    test('true at 7 days since confirmation', () {
      final b = _bike(confirmedAt: _now.subtract(const Duration(days: 7)));
      expect(needsOdometerCheck(b, _now), isTrue);
    });

    test('falls back to createdAt when never confirmed', () {
      final fresh = _bike(createdAt: _now.subtract(const Duration(days: 2)));
      expect(needsOdometerCheck(fresh, _now), isFalse);
      expect(needsOdometerCheck(_bike(), _now), isTrue);
    });

    test('24 h prompt cooldown', () {
      expect(
        needsOdometerCheck(_bike(), _now,
            lastPromptAt: _now.subtract(const Duration(hours: 23))),
        isFalse,
      );
      expect(
        needsOdometerCheck(_bike(), _now,
            lastPromptAt: _now.subtract(const Duration(hours: 25))),
        isTrue,
      );
    });

    test('archived bikes are never asked', () {
      expect(needsOdometerCheck(_bike(archived: true), _now), isFalse);
    });
  });

  group('BikeDao (real SQLite)', () {
    sqfliteFfiInit();
    late Database db;

    setUp(() async {
      databaseFactory = databaseFactoryFfi;
      db = await databaseFactory.openDatabase(inMemoryDatabasePath);
      await DatabaseHelper.instance.createSchemaForTesting(db);
      DatabaseHelper.overrideDatabaseForTesting(db);
      await db.insert('bikes', {
        'id': 'b1',
        'user_id': 'u',
        'brand': 'Bajaj',
        'model': 'Pulsar',
        'is_active': 1,
        'total_distance_m': 0.0,
        'ride_count': 0,
        'odometer_km': 500.0,
        'synced': 1,
        'created_at': '2026-01-01T00:00:00.000Z',
      });
    });

    tearDown(() async {
      DatabaseHelper.overrideDatabaseForTesting(null);
      await db.close();
    });

    Future<Map<String, Object?>> row() async =>
        (await db.query('bikes', where: 'id = ?', whereArgs: ['b1'])).single;

    test('confirmOdometer stamps the time, keeps the reading, marks dirty',
        () async {
      await BikeDao().confirmOdometer('b1', at: _now);
      final r = await row();
      expect(
          DateTime.parse(r['odometer_confirmed_at'] as String).isUtc, isTrue);
      expect(
          DateTime.parse(r['odometer_confirmed_at'] as String)
              .isAtSameMomentAs(_now),
          isTrue);
      expect(r['odometer_km'], 500.0);
      expect(r['synced'], 0);
    });

    test('updateOdometer (sync sheet save) also stamps confirmation', () async {
      await BikeDao().updateOdometer('b1', 600);
      expect((await row())['odometer_confirmed_at'], isNotNull);
    });

    test('creditedKmSince sums only this bike after the cut-off', () async {
      Future<void> credit(String id, String bike, double m, String at) =>
          db.insert('detection_odometer_credits', {
            'detection_id': id,
            'bike_id': bike,
            'distance_m': m,
            'credited_at': at,
            'trip_end': at,
          });
      await credit('old', 'b1', 9000, '2026-12-01T00:00:00.000');
      await credit('new1', 'b1', 12000, '2026-12-15T00:00:00.000');
      await credit('new2', 'b1', 3000, '2026-12-18T00:00:00.000');
      await credit('other', 'b2', 50000, '2026-12-18T00:00:00.000');
      expect(
        await BikeDao().creditedKmSince('b1', DateTime(2026, 12, 10)),
        closeTo(15.0, 1e-9),
      );
      expect(await BikeDao().creditedKmSince('nope', DateTime(2020)), 0.0);
    });

    test('v31 → v32 adds odometer_confirmed_at', () async {
      await db.execute('DROP TABLE bikes');
      await db.execute(
          'CREATE TABLE bikes (id TEXT PRIMARY KEY, odometer_km REAL)');
      await DatabaseHelper.instance.upgradeSchemaForTesting(db, 31, 32);
      final cols = (await db.rawQuery('PRAGMA table_info(bikes)'))
          .map((r) => r['name'])
          .toSet();
      expect(cols, contains('odometer_confirmed_at'));
    });
  });

  group('OdometerCheckSheet', () {
    setUp(() => SharedPreferences.setMockInitialValues({}));

    testWidgets('shows reading and credited distance; Yes confirms',
        (tester) async {
      final garage = _Garage();
      final ctx = await _pump(tester, garage);
      OdometerCheckSheet.show(ctx,
          bike: _bike(), creditedKm: 42, clock: () => _now);
      await tester.pumpAndSettle();

      expect(
          find.textContaining('12,430 km', findRichText: true), findsOneWidget);
      expect(find.textContaining('42 km from auto-detected trips'),
          findsOneWidget);

      await tester.tap(find.byKey(const Key('odometerCheckYesRight')));
      await tester.pumpAndSettle();
      expect(garage.confirmed, ['b1']);
      expect(find.byType(OdometerCheckSheet), findsNothing);
      expect(find.text('Odometer confirmed'), findsOneWidget);
    });

    testWidgets('Not now snoozes: no confirm, prompt not shown again today',
        (tester) async {
      final garage = _Garage();
      final ctx = await _pump(tester, garage);
      OdometerCheckSheet.show(ctx,
          bike: _bike(), creditedKm: 0, clock: () => _now);
      await tester.pumpAndSettle();

      await tester.tap(find.byKey(const Key('odometerCheckNotNow')));
      await tester.pumpAndSettle();
      expect(garage.confirmed, isEmpty);
      expect(await OdometerCheckSheet.lastPromptedAt('b1'), _now);
      expect(
        needsOdometerCheck(_bike(), _now.add(const Duration(hours: 1)),
            lastPromptAt: await OdometerCheckSheet.lastPromptedAt('b1')),
        isFalse,
      );
    });
  });
}
