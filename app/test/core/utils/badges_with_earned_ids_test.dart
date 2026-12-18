import 'package:flutter_test/flutter_test.dart';
import 'package:throttleiq/core/utils/badges.dart';

void main() {
  test('synced badge ids stay earned when local stats lag', () {
    final family = badgeFamilies.first;
    final locked = [
      BadgeFamilyProgress(
        family: family,
        value: 0,
        badges: [
          for (final s in family.tiers) EarnedBadge(BadgeDef(family, s), false)
        ],
      ),
    ];
    final firstId = family.tiers.first.id;
    final out = withEarnedIds(locked, [firstId]);
    expect(out.single.badges.first.earned, isTrue);
    expect(out.single.badges.skip(1).every((b) => !b.earned), isTrue);
  });
}
