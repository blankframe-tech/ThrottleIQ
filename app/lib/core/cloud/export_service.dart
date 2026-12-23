import 'dart:convert';
import 'dart:io';

import 'package:flutter/foundation.dart' show debugPrint, visibleForTesting;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:path_provider/path_provider.dart';
import 'package:throttleiq/core/utils/num_cast.dart';

import '../../features/ride/domain/calculators/speed_segments.dart';
import '../database/database_helper.dart';
import 'ride_track_loader.dart';

/// Service for exporting ride data to various formats.
///
/// Files are written to the app documents directory (Downloads is not
/// accessible via path_provider on Android); callers surface them with the
/// system share sheet (share_plus) so the user can save or send anywhere.
///
/// Points come through [RideTrackLoader], so a ride restored onto a new phone
/// exports its cloud trail rather than an empty file.
class ExportService {
  Future<Directory> _exportDir() async {
    final docs = await getApplicationDocumentsDirectory();
    final dir = Directory('${docs.path}/exports');
    if (!await dir.exists()) await dir.create(recursive: true);
    return dir;
  }

  /// Export ride data to JSON file
  Future<File?> exportRideToJSON(Map<String, dynamic> ride) async {
    try {
      final directory = await _exportDir();

      final rideId = ride['id'] as String;
      final fileName = '${await _rideFileStem(ride)}.json';
      final file = File('${directory.path}/$fileName');

      // Fetch ride points
      final points = await RideTrackLoader.load(rideId);

      final jsonData = {
        'ride': ride,
        'points': points,
        'exportedAt': DateTime.now().toIso8601String(),
      };

      await file.writeAsString(jsonEncode(jsonData), flush: true);
      return file;
    } catch (e) {
      debugPrint('Error exporting to JSON: $e');
      return null;
    }
  }

  /// Export full per-point telemetry to a CSV file — every raw column the
  /// recorder captured (speed, acceleration, jerk, altitude, heading, GPS
  /// accuracy, cornering flag), not just the polyline GPX carries or the
  /// aggregate stats JSON carries. Meant for a rider who wants to drop a
  /// ride into a spreadsheet, not just replay its route.
  Future<File?> exportRideToCSV(Map<String, dynamic> ride) async {
    try {
      final directory = await _exportDir();

      final rideId = ride['id'] as String;
      final fileName = '${await _rideFileStem(ride)}.csv';
      final file = File('${directory.path}/$fileName');

      final points = await RideTrackLoader.load(rideId);

      final buffer = StringBuffer();
      buffer.writeln('timestamp,lat,lng,speed_ms,speed_kmh,altitude_m,'
          'acceleration,jerk,heading_deg,accuracy_m,is_cornering,period_type');
      for (final p in points) {
        final speedMs = (p['speed_ms'] as num?)?.toDouble();
        final speedKmh = speedMs != null ? speedMs * 3.6 : null;
        buffer.writeln([
          p['timestamp'] ?? '',
          p['lat'] ?? '',
          p['lng'] ?? '',
          speedMs?.toStringAsFixed(2) ?? '',
          speedKmh?.toStringAsFixed(2) ?? '',
          p['altitude_m'] ?? '',
          p['acceleration'] ?? '',
          p['jerk'] ?? '',
          p['heading_deg'] ?? '',
          p['accuracy_m'] ?? '',
          p['is_cornering'] ?? '',
          p['period_type'] ?? '',
        ].join(','));
      }

      await file.writeAsString(buffer.toString(), flush: true);
      return file;
    } catch (e) {
      debugPrint('Error exporting to CSV: $e');
      return null;
    }
  }

  /// Export ride polyline to GPX file
  Future<File?> exportRideToGPX(Map<String, dynamic> ride) async {
    try {
      final directory = await _exportDir();

      final rideId = ride['id'] as String;
      final fileName = '${await _rideFileStem(ride)}.gpx';
      final file = File('${directory.path}/$fileName');

      // Fetch ride points
      final points = await RideTrackLoader.load(rideId);

      final gpxContent = generateGPX(ride, points);
      await file.writeAsString(gpxContent, flush: true);
      return file;
    } catch (e) {
      debugPrint('Error exporting to GPX: $e');
      return null;
    }
  }

  /// Export the track as KML for Google Earth: extruded to altitude and
  /// coloured by speed band.
  Future<File?> exportRideToKML(Map<String, dynamic> ride) async {
    try {
      final directory = await _exportDir();
      final file = File('${directory.path}/${await _rideFileStem(ride)}.kml');
      final points = await RideTrackLoader.load(ride['id'] as String);
      await file.writeAsString(generateKML(points), flush: true);
      return file;
    } catch (e) {
      debugPrint('Error exporting to KML: $e');
      return null;
    }
  }

  @visibleForTesting
  String generateKML(List<Map<String, dynamic>> points) {
    // KML colours are aabbggrr. Keys match SpeedBand.
    const colors = {
      SpeedBand.idle: 'ff9e9e9e',
      SpeedBand.normal: 'ff50af4c',
      SpeedBand.brisk: 'ff0098ff',
      SpeedBand.hard: 'ff3643f4',
    };
    final coords = [
      for (final p in points)
        '${p['lng']},${p['lat']},${asDouble(p['altitude_m'] ?? 0)}'
    ];
    final segments = buildSpeedSegments(
        coords, [for (final p in points) asDouble(p['speed_ms'] ?? 0)]);
    final b = StringBuffer()
      ..writeln('<?xml version="1.0" encoding="UTF-8"?>')
      ..writeln('<kml xmlns="http://www.opengis.net/kml/2.2"><Document>')
      ..writeln('<name>ThrottleIQ ride</name>');
    for (final e in colors.entries) {
      b.writeln('<Style id="${e.key.name}"><LineStyle><color>${e.value}</color>'
          '<width>4</width></LineStyle><PolyStyle><color>55${e.value.substring(2)}'
          '</color></PolyStyle></Style>');
    }
    for (final s in segments) {
      b.writeln('<Placemark><styleUrl>#${s.band.name}</styleUrl><LineString>'
          // Android altitude is above the ellipsoid, about 50 m below sea
          // level in Bangladesh: drawn at that height the line is underground.
          '<altitudeMode>clampToGround</altitudeMode>'
          '<coordinates>${s.points.join(' ')}</coordinates>'
          '</LineString></Placemark>');
    }
    b.writeln('</Document></kml>');
    return b.toString();
  }

  /// One GPX file per finished (completed or crash) ride on this phone,
  /// oldest first, through [exportRideToGPX]. The "Update required" screen's way for a rider on a
  /// blocked build to take their rides with them (GitHub #38); the files
  /// import back with "Import GPX" on a bike.
  ///
  /// Only [userId]'s (default: the signed-in rider's), since other accounts'
  /// rides stay on a shared phone. Signed out exports nothing.
  Future<List<File>> exportAllRidesToGPX({String? userId}) async {
    final uid = userId ?? RideTrackLoader.signedInUid;
    if (uid == null) return [];
    final db = await DatabaseHelper.instance.database;
    final rides = await db.query('rides',
        columns: ['id', 'start_time', 'distance_m'],
        where: "user_id = ? AND status IN ('completed', 'crash')",
        whereArgs: [uid],
        orderBy: 'start_time');
    final files = <File>[];
    for (final r in rides) {
      final file = await exportRideToGPX({
        'id': r['id'],
        'startTime': r['start_time'],
        'distanceM': r['distance_m'],
      });
      if (file != null) files.add(file);
    }
    return files;
  }

  /// Settings → "Batch export rides": every finished ride of [userId] that
  /// matches the filters, as two files: one GPX with a `<trk>` per ride and
  /// one JSON with each ride's full stats row, bike name and points. Meant for
  /// a rider who pulls months of rides into a spreadsheet or an AI model.
  /// [from] is inclusive, [to] exclusive. Returns no files when nothing matches.
  ///
  /// Both files are streamed ride by ride so hundreds of rides never sit in
  /// memory at once.
  Future<List<File>> exportRidesBatch({
    required String userId,
    String? bikeId,
    DateTime? from,
    DateTime? to,
    double? minKm,
    double? maxKm,
  }) async {
    final db = await DatabaseHelper.instance.database;
    final rows = await db.rawQuery('''
      SELECT r.*, b.brand AS bike_brand, b.model AS bike_model
      FROM rides r LEFT JOIN bikes b ON b.id = r.bike_id
      WHERE r.user_id = ? AND r.status IN ('completed', 'crash')
        ${bikeId != null ? 'AND r.bike_id = ?' : ''}
      ORDER BY r.start_time''', [userId, if (bikeId != null) bikeId]);
    // Dates filtered here, not in SQL: start_time strings mix local and UTC
    // forms, so only parsed instants compare correctly.
    final rides = rows.where((r) {
      final start = DateTime.tryParse(r['start_time'] as String? ?? '');
      final km = ((r['distance_m'] as num?) ?? 0) / 1000;
      if (start == null) return false;
      if (from != null && start.isBefore(from)) return false;
      if (to != null && !start.isBefore(to)) return false;
      if (minKm != null && km < minKm) return false;
      if (maxKm != null && km > maxKm) return false;
      return true;
    }).toList();
    if (rides.isEmpty) return [];

    final dir = await _exportDir();
    final r0 = rides.first;
    final stem = batchFileStem(
      first: DateTime.parse(r0['start_time'] as String),
      last: DateTime.parse(rides.last['start_time'] as String),
      bike: bikeId == null
          ? 'all bikes'
          : '${r0['bike_brand'] ?? ''} ${r0['bike_model'] ?? ''}',
      rideCount: rides.length,
    );
    final gpxFile = File('${dir.path}/$stem.gpx');
    final jsonFile = File('${dir.path}/$stem.json');
    final gpx = gpxFile.openWrite();
    final json = jsonFile.openWrite();
    try {
      gpx.writeln('<?xml version="1.0" encoding="UTF-8"?>');
      gpx.writeln(
          '<gpx version="1.1" creator="ThrottleIQ" xmlns="http://www.topografix.com/GPX/1/1">');
      json.write(
          '{"exportedAt":${jsonEncode(DateTime.now().toUtc().toIso8601String())},'
          '"filters":${jsonEncode({
            'bikeId': bikeId,
            'from': from?.toIso8601String(),
            'to': to?.toIso8601String(),
            'minKm': minKm,
            'maxKm': maxKm,
          })},"rideCount":${rides.length},"rides":[');
      for (var i = 0; i < rides.length; i++) {
        final r = rides[i];
        final points = await RideTrackLoader.load(r['id'] as String);
        final bike = '${r['bike_brand'] ?? ''} ${r['bike_model'] ?? ''}'.trim();
        gpx.write(_gpxTrack({
          'startTime': r['start_time'],
          'distanceM': r['distance_m'],
        }, points,
            name: '${r['start_time']}${bike.isEmpty ? '' : ' · $bike'}'));
        if (i > 0) json.write(',');
        json.write(jsonEncode({'ride': r, 'points': points}));
      }
      gpx.writeln('</gpx>');
      json.write(']}');
    } finally {
      await gpx.close();
      await json.close();
    }
    return [gpxFile, jsonFile];
  }

  /// `throttleiq_2026-03-11_0815_yamaha-r15_12.3km_3f9a`: what the ride is,
  /// read from the name alone. Local date and time, ASCII only so every share
  /// target accepts it. The ride-id tail keeps two rides that start in the
  /// same minute from overwriting each other in "export all"; re-exporting
  /// the same ride overwrites its old file.
  @visibleForTesting
  static String rideFileStem({
    required String rideId,
    required DateTime? start,
    required String bike,
    required num? distanceM,
  }) {
    if (start == null) return 'throttleiq_ride_${_slug(rideId)}';
    final t = start.toLocal();
    final km = ((distanceM ?? 0) / 1000).toStringAsFixed(1);
    return [
      'throttleiq',
      _day(t),
      '${_two(t.hour)}${_two(t.minute)}',
      _slug(bike),
      '${km}km',
      _idTail(rideId),
    ].where((p) => p.isNotEmpty).join('_');
  }

  /// `throttleiq_2026-03-01_to_2026-03-31_yamaha-r15_42-rides`: the span of
  /// the rides actually exported (not the filter), the bike, and the count.
  @visibleForTesting
  static String batchFileStem({
    required DateTime first,
    required DateTime last,
    required String bike,
    required int rideCount,
  }) =>
      [
        'throttleiq',
        _day(first.toLocal()),
        'to',
        _day(last.toLocal()),
        _slug(bike),
        '$rideCount-rides',
      ].where((p) => p.isNotEmpty).join('_');

  Future<String> _rideFileStem(Map<String, dynamic> ride) async {
    final rideId = ride['id'] as String;
    var bike = '';
    try {
      final db = await DatabaseHelper.instance.database;
      final rows = await db.rawQuery(
          'SELECT b.brand, b.model FROM rides r JOIN bikes b ON b.id = r.bike_id '
          'WHERE r.id = ?',
          [rideId]);
      if (rows.isNotEmpty) {
        bike = '${rows.first['brand']} ${rows.first['model']}';
      }
    } catch (e) {
      // The name is cosmetic; never fail an export over it.
      debugPrint('Export file name: bike lookup failed: $e');
    }
    return rideFileStem(
      rideId: rideId,
      start: DateTime.tryParse(ride['startTime'] as String? ?? ''),
      bike: bike,
      distanceM: ride['distanceM'] as num?,
    );
  }

  static String _idTail(String id) {
    final s = _slug(id).replaceAll('-', '');
    return s.substring(0, s.length < 4 ? s.length : 4);
  }

  static String _two(int n) => n.toString().padLeft(2, '0');
  static String _day(DateTime d) => '${d.year}-${_two(d.month)}-${_two(d.day)}';
  static String _slug(String s) => s
      .toLowerCase()
      .replaceAll(RegExp(r'[^a-z0-9]+'), '-')
      .replaceAll(RegExp(r'^-+|-+$'), '');

  /// Generate GPX XML string from ride data.
  ///
  /// Guarantees that `<time>` in metadata and `<trkpt>` timestamps are output in
  /// UTC (ISO-8601 with `Z`) to prevent timezone skew on services like Strava
  /// (see issues_open.md §109.3).
  @visibleForTesting
  String generateGPX(
      Map<String, dynamic> ride, List<Map<String, dynamic>> ridePoints) {
    final rawStartTime = ride['startTime'] as String? ?? '';
    final parsedStartTime = DateTime.tryParse(rawStartTime);
    final startTime = parsedStartTime != null
        ? parsedStartTime.toUtc().toIso8601String()
        : rawStartTime;

    final buffer = StringBuffer();
    buffer.writeln('<?xml version="1.0" encoding="UTF-8"?>');
    buffer.writeln(
        '<gpx version="1.1" creator="ThrottleIQ" xmlns="http://www.topografix.com/GPX/1/1">');
    buffer.writeln('  <metadata>');
    buffer.writeln('    <name>Motorcycle Ride</name>');
    buffer.writeln('    <time>$startTime</time>');

    if (ridePoints.isNotEmpty) {
      final lats = ridePoints.map<double>((p) => asDouble(p['lat'])).toList();
      final lngs = ridePoints.map<double>((p) => asDouble(p['lng'])).toList();

      final minLat = lats.reduce((a, b) => a < b ? a : b);
      final maxLat = lats.reduce((a, b) => a > b ? a : b);
      final minLng = lngs.reduce((a, b) => a < b ? a : b);
      final maxLng = lngs.reduce((a, b) => a > b ? a : b);

      buffer.writeln(
          '    <bounds minlat="$minLat" minlon="$minLng" maxlat="$maxLat" maxlon="$maxLng" />');
    }

    buffer.writeln('  </metadata>');
    buffer.write(_gpxTrack(ride, ridePoints));
    buffer.writeln('</gpx>');

    return buffer.toString();
  }

  /// One `<trk>` element for [ride]; shared by the single-ride GPX and the
  /// batch file. [name] is XML-escaped here.
  String _gpxTrack(
      Map<String, dynamic> ride, List<Map<String, dynamic>> ridePoints,
      {String name = 'Motorcycle Ride'}) {
    final distanceKm = ((ride['distanceM'] as num?) ?? 0) / 1000;
    final safeName = name
        .replaceAll('&', '&amp;')
        .replaceAll('<', '&lt;')
        .replaceAll('>', '&gt;');
    final buffer = StringBuffer();
    buffer.writeln('  <trk>');
    buffer.writeln('    <name>$safeName</name>');
    buffer.writeln(
        '    <desc>Distance: ${distanceKm.toStringAsFixed(2)} km</desc>');
    buffer.writeln('    <trkseg>');

    for (final point in ridePoints) {
      final lat = point['lat'] as num;
      final lng = point['lng'] as num;
      final rawTimestamp = point['timestamp'] as String? ?? '';
      final parsedTimestamp = DateTime.tryParse(rawTimestamp);
      final timestamp = parsedTimestamp != null
          ? parsedTimestamp.toUtc().toIso8601String()
          : rawTimestamp;
      // DB column is snake_case
      final elevation = point['altitude_m'] as num?;

      buffer.write('      <trkpt lat="$lat" lon="$lng">');
      if (elevation != null && elevation != 0) {
        buffer.write('<ele>${elevation.toStringAsFixed(2)}</ele>');
      }
      buffer.writeln('<time>$timestamp</time></trkpt>');
    }

    buffer.writeln('    </trkseg>');
    buffer.writeln('  </trk>');

    return buffer.toString();
  }

  /// Get the export directory path for display
  Future<String?> getDownloadsPath() async {
    final directory = await _exportDir();
    return directory.path;
  }
}

/// Riverpod provider for export service
final exportServiceProvider = Provider<ExportService>((ref) {
  return ExportService();
});
