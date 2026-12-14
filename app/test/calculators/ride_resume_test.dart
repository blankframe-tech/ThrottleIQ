import 'package:flutter_test/flutter_test.dart';
import 'package:throttleiq/features/ride/domain/calculators/ride_resume.dart';

/// Rebuilding a killed ride's running totals from the fixes that reached
/// disk. This is what makes "quit the app mid-ride" resumable rather than
/// merely salvageable — get it wrong and a resumed ride silently restarts its
/// distance, top speed and average from zero.
void main() {
  final t0 = DateTime.utc(2026, 5, 1, 9);

  /// ~111.19m apart per 0.001° of latitude at the equator.
  StoredFix fix(int secondsIn, double latOffset, double speedMs) => (
        time: t0.add(Duration(seconds: secondsIn)),
        lat: 23.8103 + latOffset,
        lng: 90.4125,
        speedMs: speedMs,
        accuracyM: null,
      );

  group('rebuildRideAggregates', () {
    test('an empty fix list yields the empty aggregates', () {
      expect(rebuildRideAggregates([]), same(RideResumeAggregates.empty));
    });

    test('sums distance along the track, not start-to-end', () {
      // A there-and-back: the endpoints coincide, so a naive
      // first-to-last measurement would report ~0.
      final aggregates = rebuildRideAggregates([
        fix(0, 0, 10),
        fix(10, 0.001, 10),
        fix(20, 0, 10),
      ]);

      expect(aggregates.distanceM, closeTo(222.4, 1));
    });

    test('keeps the highest speed seen, not the last', () {
      final aggregates = rebuildRideAggregates([
        fix(0, 0, 5),
        fix(10, 0.001, 27.5),
        fix(20, 0.002, 8),
      ]);

      expect(aggregates.maxSpeedMs, 27.5);
      expect(aggregates.speedCount, 3);
      expect(aggregates.speedSum, closeTo(40.5, 0.001));
    });

    test('a GPS warm-up burst is not the max after a resume (#258)', () {
      StoredFix acc(StoredFix f, double accuracyM) => (
            time: f.time,
            lat: f.lat,
            lng: f.lng,
            speedMs: f.speedMs,
            accuracyM: accuracyM,
          );
      final aggregates = rebuildRideAggregates([
        acc(fix(0, 0, 0), 5.091),
        acc(fix(3, 0.0007, 25.65), 9.657),
        acc(fix(6, 0.0014, 26.66), 12.449),
        acc(fix(9, 0.0021, 25.36), 12.317),
        acc(fix(30, 0.003, 11.24), 3.53),
      ]);
      expect(aggregates.maxSpeedMs, 11.24);
    });

    test('poor accuracy throughout still rebuilds a max (#258)', () {
      final aggregates = rebuildRideAggregates([
        (time: t0, lat: 23.8103, lng: 90.4125, speedMs: 9.0, accuracyM: 12.0),
      ]);
      expect(aggregates.maxSpeedMs, 9);
      expect(aggregates.maxSpeedGatedMs, 0);
      expect(aggregates.maxSpeedAnyMs, 9);
    });

    test('excludes stopped time from moving seconds', () {
      // Ten seconds rolling, then ten sitting at a light. Only the first gap
      // is riding time.
      final aggregates = rebuildRideAggregates([
        fix(0, 0, 10),
        fix(10, 0.001, 10),
        fix(20, 0.001, 0),
      ]);

      expect(aggregates.movingSeconds, 10);
    });

    test('reports the span the stored fixes cover', () {
      final aggregates = rebuildRideAggregates([
        fix(0, 0, 10),
        fix(600, 0.001, 10),
      ]);

      expect(aggregates.firstFixTime, t0);
      expect(aggregates.span, const Duration(minutes: 10));
    });

    test('a suspended-app gap is not counted as riding', () {
      // The app was killed for an hour between two fixes. Counting that gap
      // would both inflate moving time and crush the average speed.
      final aggregates = rebuildRideAggregates([
        fix(0, 0, 10),
        fix(3600, 0.001, 10),
      ]);

      expect(aggregates.movingSeconds, 0);
      expect(aggregates.span, const Duration(hours: 1));
    });
  });
}
