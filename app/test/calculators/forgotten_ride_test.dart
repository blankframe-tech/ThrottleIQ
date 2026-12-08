import 'package:flutter_test/flutter_test.dart';
import 'package:throttleiq/features/ride/domain/calculators/forgotten_ride.dart';

void main() {
  final t0 = DateTime.utc(2026, 12, 4, 10);
  DateTime at(int s) => t0.add(Duration(seconds: s));

  test('no cutoff while riding or in a short stop', () {
    final w = ForgottenRideWatch(t0);
    for (var s = 0; s < 5; s++) {
      w.addFix(at(s), 10);
    }
    expect(w.cutoff(at(4 + 60)), isNull, reason: 'a 1-minute signal stop');
    expect(w.cutoff(at(4 + 299)), isNull);
  });

  test('cuts back to the last vehicle-speed fix after 5 still minutes', () {
    final w = ForgottenRideWatch(t0);
    for (var s = 0; s < 5; s++) {
      w.addFix(at(s), 10);
    }
    // Walking away, then a lift: never vehicle speed.
    for (var s = 10; s < 600; s += 5) {
      w.addFix(at(s), 1.4);
    }
    expect(w.cutoff(at(4 + 300)), at(4));
    expect(w.cutoff(at(3 * 3600)), at(4), reason: 'hours later, same cut');
  });

  test('a lone GPS speed spike is not riding', () {
    final w = ForgottenRideWatch(t0);
    for (var s = 0; s < 3; s++) {
      w.addFix(at(s), 10);
    }
    w.addFix(at(100), 0);
    w.addFix(at(101), 8); // spike
    w.addFix(at(102), 0);
    expect(w.cutoff(at(2 + 300)), at(2));
  });

  test('never offers a cut when the bike never moved', () {
    final w = ForgottenRideWatch(t0)
      ..addFix(at(1), 1)
      ..addFix(at(2), 5); // one fast fix, not a run
    expect(w.cutoff(at(3600)), isNull);
  });

  test('fromFixes seeds a restored ride', () {
    final w = ForgottenRideWatch.fromFixes([
      for (var s = 0; s < 4; s++) (time: at(s), speedMs: 12.0),
      (time: at(200), speedMs: 0.0),
    ]);
    expect(w.cutoff(at(3 + 300)), at(3));
  });
}
