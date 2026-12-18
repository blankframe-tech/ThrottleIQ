import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:throttleiq/features/maintenance/presentation/widgets/up_next_card.dart';

void main() {
  final now = DateTime(2026, 12, 1, 10);

  test('km snooze is active below the target and expires at it', () {
    const s = HeroSnooze(untilKm: 15500);
    expect(s.isActive(now, 15000), isTrue);
    expect(s.isActive(now, 15499.9), isTrue);
    expect(s.isActive(now, 15500), isFalse);
    expect(s.isActive(now, 20000), isFalse);
  });

  test('date snooze expires by time, not odometer', () {
    final s = HeroSnooze(until: now.add(const Duration(days: 3)));
    expect(s.isActive(now, 99999), isTrue);
    expect(s.isActive(now.add(const Duration(days: 4)), 0), isFalse);
  });

  test('round-trips through json', () {
    final s = HeroSnooze(until: now, untilKm: 500);
    final back = HeroSnooze.fromJson(jsonDecode(jsonEncode(s.toJson())));
    expect(back.until, now);
    expect(back.untilKm, 500);
  });

  test('a legacy prefs entry (bare date string) still works', () async {
    final future = DateTime.now().add(const Duration(days: 2));
    final past = DateTime.now().subtract(const Duration(days: 2));
    SharedPreferences.setMockInitialValues({
      'maintenance_hero_snooze': jsonEncode({
        'b1|oil|100': future.toIso8601String(),
        'b1|chain|50': past.toIso8601String(),
        'b1|bad|1': 'not a date',
      }),
    });
    final n = HeroSnoozeNotifier();
    await Future<void>.delayed(Duration.zero);
    await Future<void>.delayed(Duration.zero);
    final t = DateTime.now();
    expect(n.isSnoozed('b1|oil|100', t, 0), isTrue);
    expect(n.isSnoozed('b1|chain|50', t, 0), isFalse);
    expect(n.isSnoozed('b1|bad|1', t, 0), isFalse);
    expect(n.isSnoozed('b1|none|0', t, 0), isFalse);
  });

  test('snooze(untilKm) persists and survives a reload; old entries kept',
      () async {
    SharedPreferences.setMockInitialValues({});
    final n = HeroSnoozeNotifier();
    await n.snooze('b1|oil|100', untilKm: 12500, odometerKm: 12000);
    final prefs = await SharedPreferences.getInstance();
    expect(prefs.getString('maintenance_hero_snooze'), contains('12500'));

    final reloaded = HeroSnoozeNotifier();
    await Future<void>.delayed(Duration.zero);
    await Future<void>.delayed(Duration.zero);
    expect(reloaded.isSnoozed('b1|oil|100', DateTime.now(), 12400), isTrue);
    expect(reloaded.isSnoozed('b1|oil|100', DateTime.now(), 12500), isFalse);

    // Snoozing another item drops the expired km one.
    await reloaded.snooze('b1|chain|5', days: 3, odometerKm: 13000);
    expect(reloaded.state.keys, ['b1|chain|5']);
  });
}
