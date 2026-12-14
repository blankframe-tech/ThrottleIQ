import 'package:flutter_test/flutter_test.dart';
import 'package:throttleiq/features/ride/domain/calculators/auto_ride_reconciler.dart';
import 'package:throttleiq/features/ride/domain/calculators/event_detector.dart';

/// Metres per degree of latitude, near enough for synthetic fixtures.
const _mPerDegLat = 111320.0;

/// Builds a straight-line northbound journey at a constant speed.
List<StagedFix> _journey({
  required double speedMs,
  required int seconds,
  DateTime? start,
  double? accuracyM = 5,
  int intervalSeconds = 1,
}) {
  final t0 = start ?? DateTime(2026, 8, 16, 9);
  final fixes = <StagedFix>[];
  var lat = 23.8103; // Dhaka
  const lng = 90.4125;
  for (var s = 0; s <= seconds; s += intervalSeconds) {
    fixes.add((
      timestamp: t0.add(Duration(seconds: s)),
      lat: lat,
      lng: lng,
      speedMs: speedMs,
      accuracyM: accuracyM,
      altitudeM: 10.0,
      headingDeg: 0.0,
    ));
    lat += (speedMs * intervalSeconds) / _mPerDegLat;
  }
  return fixes;
}

/// Ride 3cf8c9b3 (2026-12-14, #257/#258): timestamp, lat, lng, speed m/s,
/// accuracy m, from the exported CSV. The 03:10:26.960 row is the spike the
/// phone never saved (65.9 m/s, at the next fix's position); the burst rows
/// after it sit at 9.7-12.5 m accuracy, the real ride later at ~3.5 m.
const _ride3cf8 = '''
2026-12-14T03:10:02.612Z,23.7224214,90.3865343,0,7.7
2026-12-14T03:10:16.716Z,23.7225223,90.3866864,0,5.307
2026-12-14T03:10:24.323Z,23.72255,90.3866833,0,5.091
2026-12-14T03:10:26.960Z,23.7243003,90.3863055,65.9,9.7
2026-12-14T03:10:27.706Z,23.7243003,90.3863055,25.65,9.657
2026-12-14T03:10:30.758Z,23.7249575,90.3862155,26.66,12.449
2026-12-14T03:10:31.702Z,23.7251122,90.386207,18.25,12.531
2026-12-14T03:10:32.702Z,23.7253402,90.386212,25.36,12.317
2026-12-14T03:10:40.714Z,23.7257626,90.386357,3.19,5.501
2026-12-14T03:14:03.616Z,23.7375067,90.3901533,7.24,3.516
2026-12-14T03:14:04.616Z,23.7375583,90.3901883,6.80,3.516
2026-12-14T03:14:05.615Z,23.7376083,90.390225,6.96,3.533
2026-12-14T03:14:10.615Z,23.7379717,90.390465,10.12,3.566
2026-12-14T03:14:11.616Z,23.738055,90.39052,10.91,3.55
2026-12-14T03:14:12.616Z,23.7381483,90.390575,11.24,3.533
2026-12-14T03:14:17.616Z,23.7384667,90.3907667,5.81,3.583
2026-12-14T03:14:18.615Z,23.7385067,90.3907933,5.56,3.616
2026-12-14T03:14:19.616Z,23.7385617,90.3908117,6.01,3.65
''';

StagedFix _row(String line) {
  final c = line.split(',');
  return (
    timestamp: DateTime.parse(c[0]),
    lat: double.parse(c[1]),
    lng: double.parse(c[2]),
    speedMs: double.parse(c[3]),
    accuracyM: double.parse(c[4]),
    altitudeM: null,
    headingDeg: null,
  );
}

void main() {
  late AutoRideReconciler reconciler;

  setUp(() => reconciler = AutoRideReconciler());

  group('rejection', () {
    test('rejects a detection with too few fixes', () {
      final outcome = reconciler.reconcile(_journey(speedMs: 11, seconds: 5));
      expect(outcome.isAccepted, isFalse);
      expect(outcome.rejectionReason, ReconcileRejection.tooFewFixes);
    });

    test('rejects walking pace — wheeling the bike out is not a ride', () {
      final outcome =
          reconciler.reconcile(_journey(speedMs: 1.4, seconds: 600));
      expect(outcome.isAccepted, isFalse);
      expect(outcome.rejectionReason, ReconcileRejection.tooSlow);
    });

    test('rejects a stationary phone that never moved', () {
      final outcome = reconciler.reconcile(_journey(speedMs: 0, seconds: 600));
      expect(outcome.isAccepted, isFalse);
      expect(outcome.rejectionReason, ReconcileRejection.noMovement);
    });

    test('rejects a short hop below the distance floor', () {
      // 6 m/s for 30 s ≈ 180 m — over the speed floor, under the distance one.
      final outcome = reconciler.reconcile(_journey(speedMs: 6, seconds: 30));
      expect(outcome.isAccepted, isFalse);
      // 31 fixes clears minFixes, so this must fail on distance, not count.
      expect(outcome.rejectionReason, ReconcileRejection.tooShortDistance);
    });

    test('drops fixes worse than the accuracy gate before anything else', () {
      // Same journey, but every fix is beyond SensorConstants.maxGpsAccuracyM.
      // Nothing survives the gate, so it can't have enough fixes to be a ride.
      final outcome = reconciler.reconcile(
        _journey(speedMs: 11, seconds: 600, accuracyM: 80),
      );
      expect(outcome.isAccepted, isFalse);
      expect(outcome.rejectionReason, ReconcileRejection.tooFewFixes);
    });
  });

  group('acceptance', () {
    test('rebuilds a realistic commute', () {
      // 40 km/h for five minutes ≈ 3.3 km.
      final outcome = reconciler.reconcile(
        _journey(speedMs: 11.1, seconds: 300),
      );

      expect(outcome.isAccepted, isTrue);
      final ride = outcome.ride!;

      expect(ride.durationSeconds, 300);
      expect(ride.distanceM, closeTo(3330, 60));
      expect(ride.maxSpeedMs, closeTo(11.1, 0.01));
      // Constant speed above the moving threshold for the whole journey.
      expect(ride.movingSeconds, 300);
      // distance ÷ moving time, matching average_speed.dart.
      expect(ride.avgSpeedMs, closeTo(11.1, 0.3));
      expect(ride.points, isNotEmpty);
      expect(ride.crashSuspected, isFalse);
    });

    test('thins persisted points on a steady stretch but keeps every metre',
        () {
      final outcome = reconciler.reconcile(
        _journey(speedMs: 11.1, seconds: 300),
      );
      final ride = outcome.ride!;

      // RecordingCadencePolicy only ever thins what is WRITTEN. Distance is
      // summed from every fix, so a thinned point list must not shrink it —
      // this is the invariant the live path holds and the replay must too.
      expect(ride.points.length, lessThan(301));
      expect(ride.distanceM, closeTo(3330, 60));
    });

    test('point rows carry the columns ride_points expects', () {
      final ride =
          reconciler.reconcile(_journey(speedMs: 11.1, seconds: 300)).ride!;
      final first = ride.points.first;

      for (final column in [
        'timestamp',
        'lat',
        'lng',
        'speed_ms',
        'acceleration',
        'jerk',
        'altitude_m',
        'period_type',
        'accuracy_m',
        'heading_deg',
        'confidence',
        'imu_quality',
        'is_cornering',
      ]) {
        expect(first.containsKey(column), isTrue, reason: 'missing $column');
      }
      // ride_id is stamped by the caller, not the reconciler.
      expect(first.containsKey('ride_id'), isFalse);
    });

    test(
        'a trailing implausible GPS jump with no raw speed signal does not '
        'inflate distance (DOCS/Handoff for agents and Todos/issues_open.md or issues_fixed.md §62, found while fixing §62.8)',
        () {
      // A steady 5-minute commute (~3330 m), with the FINAL fix corrupted
      // into a multi-km teleport reporting an implausible speed — both the
      // raw reported speed and the position-derived speed for that fix are
      // implausible, so it must fall into the reject branch. Put at the
      // TAIL specifically so there's no subsequent fix to interact with —
      // isolating exactly the bug that was fixed (that branch used to leave
      // distDelta non-zero, so the rejected sample's fabricated distance
      // still landed in the total) without touching the separate, harder
      // "how should the fix right after a glitch treat its now-corrupted
      // reference point" question this test deliberately doesn't explore.
      final fixes = _journey(speedMs: 11.1, seconds: 300)
          .map((f) => f)
          .toList(growable: true);
      final last = fixes.last;
      fixes[fixes.length - 1] = (
        timestamp: last.timestamp,
        lat: last.lat + 0.05, // ~5.5 km north in a single 1s tick
        lng: last.lng,
        speedMs: 250.0, // far above SensorConstants.maxPlausibleSpeedMs
        accuracyM: last.accuracyM,
        altitudeM: last.altitudeM,
        headingDeg: last.headingDeg,
      );

      final ride = reconciler.reconcile(fixes).ride!;

      // Without the fix, this would be inflated by ~5.5 km to ~8700 m.
      expect(ride.distanceM, closeTo(3330, 100));
    });
  });

  group('replay honesty', () {
    test('a replayed journey does not manufacture a crash', () {
      // The regression this guards: EventDetector used to read DateTime.now()
      // internally. Replaying an hour of fixes takes milliseconds, so every
      // sample landed inside the same 2-second crash window and an ordinary
      // ride could trip the detector. With `at:` threaded through, the windows
      // are measured against the fixes' own timestamps.
      final outcome = reconciler.reconcile(
        _journey(speedMs: 11.1, seconds: 900),
      );
      expect(outcome.ride!.crashSuspected, isFalse);
    });

    test('EventDetector honours the injected clock', () {
      final detector = EventDetector();
      final t0 = DateTime(2026, 8, 16, 9);

      // A high-acceleration spike, then a stop — but ten seconds later, well
      // outside the two-second crash window. Real riding, not a crash.
      detector.detect(accel: 90.0, jerk: 12.0, speedMs: 15.0, at: t0);
      final late = detector.detect(
        accel: -85.0,
        jerk: -12.0,
        speedMs: 0.0,
        at: t0.add(const Duration(seconds: 10)),
      );

      expect(late, isNot(RideAlert.crash));
    });

    test('an injected clock still detects a genuine crash', () {
      final detector = EventDetector();
      final t0 = DateTime(2026, 8, 16, 9);

      // Same signal, compressed into the real window: spike and speed drop
      // within two seconds. This must still fire, or the clock injection would
      // have quietly disabled crash detection instead of correcting it.
      detector.detect(accel: 90.0, jerk: 12.0, speedMs: 15.0, at: t0);
      final alert = detector.detect(
        accel: -85.0,
        jerk: -12.0,
        speedMs: 0.5,
        at: t0.add(const Duration(milliseconds: 900)),
      );

      expect(alert, RideAlert.crash);
    });
  });

  group('measure (daily summary, no ride gate)', () {
    test('measures a jam-split fragment that reconcile would reject', () {
      // ~165 m at 5.5 m/s: under minDistanceM on its own.
      final fragment = _journey(speedMs: 5.5, seconds: 30);
      expect(reconciler.reconcile(fragment).isAccepted, isFalse);

      final m = reconciler.measure(fragment);
      expect(m, isNotNull);
      expect(m!.distanceM, closeTo(165, 15));
      expect(m.durationSeconds, 30);
    });

    test('agrees with reconcile on an accepted ride', () {
      final ride = _journey(speedMs: 11, seconds: 300);
      final accepted = reconciler.reconcile(ride).ride!;
      final measured = reconciler.measure(ride)!;
      expect(measured.distanceM, accepted.distanceM);
      expect(measured.movingSeconds, accepted.movingSeconds);
      expect(measured.durationSeconds, accepted.durationSeconds);
    });

    test('null with fewer than two usable fixes', () {
      expect(reconciler.measure(_journey(speedMs: 11, seconds: 0)), isNull);
      expect(
          reconciler.measure(_journey(speedMs: 11, seconds: 60, accuracyM: 80)),
          isNull);
    });
  });

  group('max speed (#257, #258)', () {
    test('ride 3cf8c9b3: neither the spike nor the warm-up burst is the max',
        () {
      final fixes = [
        for (final l in _ride3cf8.trim().split('\n')) _row(l),
      ];
      final m = reconciler.measure(fixes)!;
      // Was 65.9 m/s (237 km/h).
      expect(m.maxSpeedMs, closeTo(11.24, 1e-9));
      expect(m.peakSpeedMs, closeTo(26.66, 1e-9));
      expect(m.distanceM, greaterThan(0));
    });

    test('a hard launch with good accuracy keeps its max', () {
      final t0 = DateTime(2026, 12, 14, 9);
      var lat = 23.8103;
      StagedFix at(double s, double speed, double metres) {
        lat += metres / _mPerDegLat;
        return (
          timestamp: t0.add(Duration(milliseconds: (s * 1000).round())),
          lat: lat,
          lng: 90.4125,
          speedMs: speed,
          accuracyM: 4,
          altitudeM: null,
          headingDeg: null,
        );
      }

      final m = reconciler.measure([
        at(0, 0, 0),
        at(1, 8, 4),
        at(2, 16, 12),
        at(3.5, 25, 30.75),
      ])!;
      expect(m.maxSpeedMs, 25);
    });

    test('unknown accuracy (GPX import) keeps its max', () {
      final m = reconciler
          .measure(_journey(speedMs: 11, seconds: 60, accuracyM: null))!;
      expect(m.maxSpeedMs, 11);
    });

    test('a ride with poor accuracy throughout falls back to the ungated max',
        () {
      final m = reconciler
          .measure(_journey(speedMs: 11, seconds: 60, accuracyM: 12))!;
      expect(m.maxSpeedMs, 11);
      expect(
          reconciler
              .reconcile(_journey(speedMs: 11, seconds: 300, accuracyM: 12))
              .isAccepted,
          isTrue);
    });

    test('max speed never comes from a clamped or rejected fix', () {
      // 10 -> 40 -> 10 m/s: the 40 is clamped to 22, which used to be the max.
      final fixes = _journey(speedMs: 10, seconds: 60);
      final spike = fixes[30];
      fixes[30] = (
        timestamp: spike.timestamp,
        lat: spike.lat,
        lng: spike.lng,
        speedMs: 40,
        accuracyM: spike.accuracyM,
        altitudeM: spike.altitudeM,
        headingDeg: spike.headingDeg,
      );
      expect(reconciler.measure(fixes)!.maxSpeedMs, 10);
    });
  });
}
