import 'package:flutter_test/flutter_test.dart';
import 'package:throttleiq/core/utils/riding_score.dart';

void main() {
  group('computeRidingScore', () {
    test('is 100 with no events', () {
      expect(
        computeRidingScore(
            hardBrakes: 0, rapidAccel: 0, highJerk: 0, distanceKm: 10),
        100,
      );
    });

    test('deducts 5 per hard brake, 3 per rapid accel, 1 per high jerk', () {
      expect(
        computeRidingScore(
            hardBrakes: 2, rapidAccel: 1, highJerk: 3, distanceKm: 10),
        100 - (2 * 5) - (1 * 3) - (3 * 1),
      );
    });

    test('clamps at 0, never goes negative', () {
      expect(
        computeRidingScore(
            hardBrakes: 50, rapidAccel: 0, highJerk: 0, distanceKm: 10),
        0,
      );
    });
  });

  group('computeRidingScore distance scaling', () {
    int score(double km, {int brakes = 2}) => computeRidingScore(
        hardBrakes: brakes, rapidAccel: 0, highJerk: 0, distanceKm: km);

    test('a long ride is judged per 10 km', () {
      expect(score(200, brakes: 20), 95);
      expect(score(25), 96);
    });

    test('rides under 10 km are judged as 10 km', () {
      expect(score(0), 90);
      expect(score(2), 90);
    });
  });

  group('ridingScoreTier', () {
    test('80 and above is smooth', () {
      expect(ridingScoreTier(80), RidingScoreTier.smooth);
      expect(ridingScoreTier(100), RidingScoreTier.smooth);
    });

    test('60 to 79 is steady', () {
      expect(ridingScoreTier(60), RidingScoreTier.steady);
      expect(ridingScoreTier(79), RidingScoreTier.steady);
    });

    test('below 60 is aggressive', () {
      expect(ridingScoreTier(59), RidingScoreTier.aggressive);
      expect(ridingScoreTier(0), RidingScoreTier.aggressive);
    });
  });
}
