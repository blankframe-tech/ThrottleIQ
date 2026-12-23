import 'package:flutter_test/flutter_test.dart';
import 'package:throttleiq/core/cloud/export_service.dart';
import 'package:throttleiq/features/ride/data/ride_report_pdf.dart';
import 'package:throttleiq/features/ride/domain/calculators/event_detector.dart';
import 'package:throttleiq/features/ride/domain/calculators/lap_detector.dart';
import 'package:throttleiq/features/ride/domain/calculators/ride_analysis.dart';
import 'package:throttleiq/features/ride/domain/calculators/speed_segments.dart';
import 'package:throttleiq/features/ride/domain/calculators/telemetry_health.dart';
import 'package:throttleiq/features/ride/domain/calculators/voice_coach_cue.dart';

void main() {
  final t0 = DateTime.utc(2026, 1, 1, 8);

  /// One sample per second, turning [turn] degrees each while cornering.
  List<TrackSample> ride(int n,
          {double speed = 15, double turn = 0, double climb = 0}) =>
      [
        for (var i = 0; i < n; i++)
          TrackSample(
            time: t0.add(Duration(seconds: i)),
            lat: 23.8 + i * speed / 111000,
            lng: 90.4,
            speedMs: speed,
            headingDeg: (i * turn) % 360,
            altitudeM: 10 + i * climb,
          ),
      ];

  group('RideAnalysis', () {
    test('a right-hand bend reads as one right corner with lean', () {
      final a = RideAnalysis.of(ride(20, turn: 10));
      expect(a.corners.total, 1);
      expect(a.corners.right, 1);
      expect(a.corners.leaningShare, closeTo(1, 0.01));
      expect(a.readings.last!.leanDeg, greaterThan(10));
    });

    test('speed bands and climb on a straight road', () {
      final a = RideAnalysis.of(ride(60, climb: 0.75));
      expect(a.timeShare(SpeedBand.brisk), 1);
      expect(a.distanceShare(SpeedBand.brisk), 1);
      expect(a.corners.total, 0);
      expect(a.maxGradePercent, closeTo(5, 0.2));
      expect(a.climbRateMPerMin, closeTo(45, 1));
    });

    test('altitude noise on a flat road is not a gradient', () {
      final a = RideAnalysis.of([
        for (var i = 0; i < 120; i++)
          TrackSample(
            time: t0.add(Duration(seconds: i)),
            lat: 23.8 + i * 10 / 111000,
            lng: 90.4,
            speedMs: 10,
            altitudeM: i.isEven ? 6 : 14,
          ),
      ]);
      expect(a.maxGradePercent ?? 0, lessThan(3));
    });

    test('a wait with no fixes counts as stopped', () {
      TrackSample at(int second, {bool segmentStart = false}) => TrackSample(
            time: t0.add(Duration(seconds: second)),
            lat: 23.8,
            lng: 90.4,
            speedMs: 3,
            segmentStart: segmentStart,
          );
      expect(RideAnalysis.of([at(0), at(45)]).timeShare(SpeedBand.idle), 1);
      expect(
          RideAnalysis.of([at(0), at(45, segmentStart: true)])
              .timeShare(SpeedBand.idle),
          0);
    });

    test('an empty track measures nothing', () {
      final a = RideAnalysis.of(const []);
      expect(a.timeShare(SpeedBand.idle), 0);
      expect(a.maxGradePercent, isNull);
      expect(a.speedVariation, isNull);
    });

    test('a row without a timestamp is dropped', () {
      expect(TrackSample.fromRow({'lat': 1.0, 'lng': 2.0}), isNull);
    });
  });

  test('per100Km and skill scores skip what was not measured', () {
    expect(per100Km(2, 500), isNull);
    expect(per100Km(2, 50000), 4);
    final s = SkillScores.of(
      distanceM: 100000,
      hardBrakes: 5,
      rapidAccels: 0,
      overspeeds: null,
      maxLeanLeftDeg: 30,
      maxLeanRightDeg: 15,
      speedVariation: null,
    );
    expect((s.braking, s.throttle, s.cornering, s.pace, s.speed),
        (90, 100, 50, null, null));
  });

  test('one event on a short ride is not the worst possible score', () {
    final s = SkillScores.of(
      distanceM: 1500,
      hardBrakes: 0,
      rapidAccels: 1,
      overspeeds: null,
      maxLeanLeftDeg: null,
      maxLeanRightDeg: null,
      speedVariation: null,
    );
    expect((s.braking, s.throttle), (100, 60));
  });

  test('a lap needs the rider to leave the line and come back', () {
    final d = LapDetector(lat: 23.8, lng: 90.4, at: Duration.zero);
    expect(d.add(23.8, 90.4, const Duration(seconds: 60)), isFalse);
    expect(d.add(23.802, 90.4, const Duration(seconds: 70)), isFalse);
    expect(d.add(23.8, 90.4, const Duration(seconds: 90)), isTrue);
    expect(d.add(23.8, 90.4, const Duration(seconds: 120)), isFalse);
    expect(d.best, const Duration(seconds: 90));
  });

  test('voice coach speaks on new alerts and new lean milestones only', () {
    ({CoachCue cue, int? deg})? cue(RideAlert a, RideAlert b,
            [double? from, double? to]) =>
        coachCue(
            previousAlert: a,
            alert: b,
            previousMaxLeanDeg: from,
            maxLeanDeg: to);
    expect(cue(RideAlert.none, RideAlert.overspeed)?.cue, CoachCue.overspeed);
    expect(cue(RideAlert.overspeed, RideAlert.overspeed), isNull);
    expect(cue(RideAlert.none, RideAlert.none, 20, 37)?.deg, 35);
    expect(cue(RideAlert.none, RideAlert.none, 37, 40), isNull);
  });

  test('telemetry health score', () {
    expect(
        telemetryHealthScore(
            gpsAccuracyM: 5, imuAvailable: true, batteryExempt: true),
        100);
    expect(
        telemetryHealthScore(
            gpsAccuracyM: null, imuAvailable: false, batteryExempt: false),
        0);
  });

  test('KML carries speed-coloured segments clamped to the ground', () {
    final kml = ExportService().generateKML([
      {'lat': 1.0, 'lng': 2.0, 'speed_ms': 5, 'altitude_m': 7},
      {'lat': 1.1, 'lng': 2.1, 'speed_ms': 5, 'altitude_m': null},
    ]);
    expect(kml, contains('<styleUrl>#normal</styleUrl>'));
    expect(kml, contains('<altitudeMode>clampToGround</altitudeMode>'));
    expect(kml, isNot(contains('<extrude>')));
    expect(kml, contains('<coordinates>2.0,1.0,7.0 2.1,1.1,0.0</coordinates>'));
  });

  test('the PDF report builds, including a track that never moved', () async {
    final bytes = await buildRideReportPdf(const RideReport(
      title: 't',
      subtitle: 's',
      stats: [('a', 'b')],
      routeTitle: 'r',
      speedTitle: 'v',
      gTitle: 'g',
      skillsTitle: 'k',
      route: [(90.4, 23.8), (90.4, 23.8)],
      speedsKmh: [0, 0],
      gTrace: [(0.2, -0.4)],
      skills: [('x', 80)],
    ));
    expect(String.fromCharCodes(bytes.take(4)), '%PDF');
  });
}
