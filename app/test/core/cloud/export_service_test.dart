import 'dart:convert';
import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'package:throttleiq/core/cloud/export_service.dart';
import 'package:throttleiq/core/database/database_helper.dart';

void main() {
  late ExportService service;

  setUp(() {
    service = ExportService();
  });

  group('ExportService.generateGPX - Timezone & UTC formatting (§109.3)', () {
    test(
        'converts local startTime without offset into UTC ISO-8601 with Z in <time>',
        () {
      // Local ISO string without timezone (e.g. 10:30 local in Dhaka UTC+6 is 04:30 UTC)
      final localDate = DateTime(2026, 10, 22, 10, 30, 0);
      final ride = {
        'id': 'ride-123',
        'startTime': localDate
            .toIso8601String(), // Local time representation without 'Z'
        'distanceM': 15000,
      };

      final gpx = service.generateGPX(ride, []);

      final expectedUtcTime = localDate.toUtc().toIso8601String();
      expect(gpx, contains('<time>$expectedUtcTime</time>'));
      expect(expectedUtcTime.endsWith('Z'), isTrue);
    });

    test('preserves already UTC startTime with trailing Z', () {
      const utcTime = '2026-10-22T04:30:00.000Z';
      final ride = {
        'id': 'ride-123',
        'startTime': utcTime,
        'distanceM': 5000,
      };

      final gpx = service.generateGPX(ride, []);

      expect(gpx, contains('<time>$utcTime</time>'));
    });

    test('converts track point timestamps to UTC ISO-8601 with Z', () {
      final pointTime = DateTime(2026, 10, 22, 10, 31, 0);
      final ride = {
        'id': 'ride-123',
        'startTime': '2026-10-22T04:30:00.000Z',
        'distanceM': 1000,
      };
      final points = [
        {
          'lat': 23.8103,
          'lng': 90.4125,
          'timestamp': pointTime.toIso8601String(),
          'altitude_m': 12.5,
        },
      ];

      final gpx = service.generateGPX(ride, points);

      final expectedPointUtc = pointTime.toUtc().toIso8601String();
      expect(gpx, contains('<trkpt lat="23.8103" lon="90.4125">'));
      expect(gpx, contains('<ele>12.50</ele>'));
      expect(gpx, contains('<time>$expectedPointUtc</time></trkpt>'));
      expect(expectedPointUtc.endsWith('Z'), isTrue);
    });

    test('computes bounds and distance properly in GPX', () {
      final ride = {
        'id': 'ride-456',
        'startTime': '2026-10-22T04:00:00.000Z',
        'distanceM': 2500,
      };
      final points = [
        {
          'lat': 23.8100,
          'lng': 90.4100,
          'timestamp': '2026-10-22T04:00:00.000Z',
          'altitude_m': 10.0,
        },
        {
          'lat': 23.8200,
          'lng': 90.4200,
          'timestamp': '2026-10-22T04:05:00.000Z',
          'altitude_m': 0.0, // 0 elevation should not produce <ele>
        },
      ];

      final gpx = service.generateGPX(ride, points);

      expect(gpx, contains('<desc>Distance: 2.50 km</desc>'));
      expect(
          gpx,
          contains(
              '<bounds minlat="23.81" minlon="90.41" maxlat="23.82" maxlon="90.42" />'));
      expect(gpx, contains('<ele>10.00</ele>'));
      // Second point has elevation 0.0, so no <ele> tag for it
      expect(
          gpx,
          contains(
              '<trkpt lat="23.82" lon="90.42"><time>2026-10-22T04:05:00.000Z</time></trkpt>'));
    });
  });

  group('ExportService.exportAllRidesToGPX (#38)', () {
    const pathChannel = MethodChannel('plugins.flutter.io/path_provider');
    late Database db;
    late Directory docs;

    setUp(() async {
      TestWidgetsFlutterBinding.ensureInitialized();
      docs = await Directory.systemTemp.createTemp('export_all_');
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
          .setMockMethodCallHandler(pathChannel, (_) async => docs.path);
      sqfliteFfiInit();
      databaseFactory = databaseFactoryFfi;
      db = await databaseFactory.openDatabase(inMemoryDatabasePath);
      await DatabaseHelper.instance.createSchemaForTesting(db);
      DatabaseHelper.overrideDatabaseForTesting(db);
      for (final (id, status) in [
        ('done', 'completed'),
        ('crashed', 'crash'),
        ('live', 'active'),
      ]) {
        await db.insert('rides', {
          'id': id,
          'user_id': 'u1',
          'bike_id': 'b1',
          'start_time': '2026-10-22T10:00:00.000',
          'distance_m': 1000.0,
          'status': status,
          'created_at': '2026-10-22T10:00:00.000',
        });
        await db.insert('ride_points', {
          'ride_id': id,
          'timestamp': '2026-10-22T10:00:00.000',
          'lat': 23.8,
          'lng': 90.4,
          'speed_ms': 0.0,
        });
      }
    });

    tearDown(() async {
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
          .setMockMethodCallHandler(pathChannel, null);
      DatabaseHelper.overrideDatabaseForTesting(null);
      await db.close();
      await docs.delete(recursive: true);
    });

    test('writes one GPX per finished ride, skipping the live one', () async {
      await db.insert('rides', {
        'id': 'theirs',
        'user_id': 'u2',
        'bike_id': 'b2',
        'start_time': '2026-10-22T11:00:00.000',
        'status': 'completed',
        'created_at': '2026-10-22T11:00:00.000',
      });
      final files = await service.exportAllRidesToGPX(userId: 'u1');
      expect(files.map((f) => f.uri.pathSegments.last),
          everyElement(endsWith('.gpx')));
      // No bike row in this fixture, so the name is date, time, km, id tail.
      final t = DateTime.parse('2026-10-22T10:00:00.000');
      final hhmm = '${t.hour.toString().padLeft(2, '0')}'
          '${t.minute.toString().padLeft(2, '0')}';
      expect(files.map((f) => f.uri.pathSegments.last), [
        'throttleiq_2026-10-22_${hhmm}_1.0km_done.gpx',
        'throttleiq_2026-10-22_${hhmm}_1.0km_cras.gpx',
      ]);
      for (final f in files) {
        expect(await f.readAsString(), contains('<trkpt lat="23.8"'));
      }
    });
  });

  group('ExportService.exportRidesBatch', () {
    const pathChannel = MethodChannel('plugins.flutter.io/path_provider');
    late Database db;
    late Directory docs;

    setUp(() async {
      TestWidgetsFlutterBinding.ensureInitialized();
      docs = await Directory.systemTemp.createTemp('export_batch_');
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
          .setMockMethodCallHandler(pathChannel, (_) async => docs.path);
      sqfliteFfiInit();
      databaseFactory = databaseFactoryFfi;
      db = await databaseFactory.openDatabase(inMemoryDatabasePath);
      await DatabaseHelper.instance.createSchemaForTesting(db);
      DatabaseHelper.overrideDatabaseForTesting(db);
      await db.insert('bikes', {
        'id': 'b1',
        'user_id': 'u1',
        'brand': 'Yamaha',
        'model': 'R15 <v4> & co',
        'created_at': '2026-01-01T00:00:00.000',
      });
      // (id, user, bike, start, km, status)
      for (final (id, user, bike, start, km, status) in [
        ('short', 'u1', 'b1', '2026-03-10T08:00:00.000', 0.5, 'completed'),
        ('mid', 'u1', 'b1', '2026-03-11T08:00:00.000', 12.0, 'completed'),
        ('long', 'u1', 'b1', '2026-03-12T08:00:00.000', 300.0, 'crash'),
        ('old', 'u1', 'b1', '2025-12-01T08:00:00.000', 12.0, 'completed'),
        (
          'other_bike',
          'u1',
          'b2',
          '2026-03-11T09:00:00.000',
          12.0,
          'completed'
        ),
        (
          'other_user',
          'u2',
          'b1',
          '2026-03-11T10:00:00.000',
          12.0,
          'completed'
        ),
        ('live', 'u1', 'b1', '2026-03-11T11:00:00.000', 12.0, 'active'),
      ]) {
        await db.insert('rides', {
          'id': id,
          'user_id': user,
          'bike_id': bike,
          'start_time': start,
          'distance_m': km * 1000,
          'status': status,
          'created_at': start,
        });
        await db.insert('ride_points', {
          'ride_id': id,
          'timestamp': start,
          'lat': 23.8,
          'lng': 90.4,
          'speed_ms': 0.0,
        });
      }
    });

    tearDown(() async {
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
          .setMockMethodCallHandler(pathChannel, null);
      DatabaseHelper.overrideDatabaseForTesting(null);
      await db.close();
      await docs.delete(recursive: true);
    });

    Future<List<String>> exportedIds(List<File> files) async {
      final json = jsonDecode(await files[1].readAsString()) as Map;
      return [for (final r in json['rides'] as List) r['ride']['id'] as String];
    }

    test('filters by user, bike, dates and km; skips live rides', () async {
      final files = await service.exportRidesBatch(
        userId: 'u1',
        bikeId: 'b1',
        from: DateTime(2026, 3, 1),
        to: DateTime(2026, 4, 1),
        minKm: 1,
        maxKm: 100,
      );
      expect(await exportedIds(files), ['mid']);
      expect(files.map((f) => f.uri.pathSegments.last), [
        'throttleiq_2026-03-11_to_2026-03-11_yamaha-r15-v4-co_1-rides.gpx',
        'throttleiq_2026-03-11_to_2026-03-11_yamaha-r15-v4-co_1-rides.json',
      ]);
    });

    test('no filters: every finished ride of the user, oldest first', () async {
      final files = await service.exportRidesBatch(userId: 'u1');
      expect(await exportedIds(files),
          ['old', 'short', 'mid', 'other_bike', 'long']);
      expect(files[0].uri.pathSegments.last,
          'throttleiq_2025-12-01_to_2026-03-12_all-bikes_5-rides.gpx');
      final gpx = await files[0].readAsString();
      expect('<trk>'.allMatches(gpx).length, 5);
      expect(gpx.trim(), endsWith('</gpx>'));
      expect(gpx, contains('R15 &lt;v4&gt; &amp; co'));
      final json = jsonDecode(await files[1].readAsString()) as Map;
      expect(json['rideCount'], 5);
      expect((json['rides'] as List).first['points'], hasLength(1));
    });

    test('returns no files when nothing matches', () async {
      expect(
          await service.exportRidesBatch(userId: 'u1', minKm: 1000), isEmpty);
    });
  });

  group('ExportService.rideFileStem', () {
    test('reads as date, local time, bike, km, id tail', () {
      expect(
        ExportService.rideFileStem(
          rideId: '3f9a1c2e-0000-4000-8000-000000000000',
          start: DateTime(2026, 3, 11, 8, 5),
          bike: 'Suzuki Gixxer SF (2023)',
          distanceM: 12345,
        ),
        'throttleiq_2026-03-11_0805_suzuki-gixxer-sf-2023_12.3km_3f9a',
      );
    });

    test('drops a non-Latin or missing bike name instead of leaving gaps', () {
      expect(
        ExportService.rideFileStem(
          rideId: 'ab',
          start: DateTime(2026, 3, 11, 8, 5),
          bike: 'বাইক',
          distanceM: null,
        ),
        'throttleiq_2026-03-11_0805_0.0km_ab',
      );
    });

    test('falls back to the ride id when the start time is unreadable', () {
      expect(
        ExportService.rideFileStem(
            rideId: 'R-1', start: null, bike: '', distanceM: 5),
        'throttleiq_ride_r-1',
      );
    });
  });
}
