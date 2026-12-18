import 'package:flutter_test/flutter_test.dart';
import 'package:throttleiq/core/services/app_modules.dart';
import 'package:throttleiq/core/services/module_goals.dart';

void main() {
  group('ModuleGoals', () {
    test('from default AppModules ticks all four', () {
      final g = ModuleGoals.from(const AppModules());
      expect(g.tracking, isTrue);
      expect(g.connect, isTrue);
      expect(g.help, isTrue);
      expect(g.local, isTrue);
      expect(g.noneTicked, isFalse);
    });

    test('from forumsOnly unticks connect and keeps help ticked', () {
      final g = ModuleGoals.from(
        const AppModules(community: CommunityMode.forumsOnly),
      );
      expect(g.connect, isFalse);
      expect(g.help, isTrue);
      expect(g.tracking, isTrue);
      expect(g.local, isTrue);
    });

    test('from all off leaves all false and noneTicked true', () {
      final g = ModuleGoals.from(
        const AppModules(
          community: CommunityMode.off,
          places: false,
          rideTracking: false,
        ),
      );
      expect(g.tracking, isFalse);
      expect(g.connect, isFalse);
      expect(g.help, isFalse);
      expect(g.local, isFalse);
      expect(g.noneTicked, isTrue);
    });

    test('applyTo with connect=true and help=false sets community full', () {
      const g = ModuleGoals(
        tracking: true,
        connect: true,
        help: false,
        local: true,
      );
      final m = g.applyTo(const AppModules(community: CommunityMode.off));
      expect(m.community, CommunityMode.full);
    });

    test('applyTo with connect=false and help=true sets forumsOnly', () {
      const g = ModuleGoals(
        tracking: true,
        connect: false,
        help: true,
        local: true,
      );
      final m = g.applyTo(const AppModules(community: CommunityMode.full));
      expect(m.community, CommunityMode.forumsOnly);
    });

    test('applyTo with connect=false and help=false sets community off', () {
      const g = ModuleGoals(
        tracking: false,
        connect: false,
        help: false,
        local: false,
      );
      final m = g.applyTo(const AppModules(community: CommunityMode.full));
      expect(m.community, CommunityMode.off);
      expect(m.places, isFalse);
      expect(m.rideTracking, isFalse);
    });

    test('applyTo preserves simple mode', () {
      const g = ModuleGoals(
        tracking: false,
        connect: false,
        help: true,
        local: false,
      );
      final m = g.applyTo(const AppModules(simple: true));
      expect(m.simple, isTrue);
      expect(m.community, CommunityMode.forumsOnly);
      expect(m.places, isFalse);
      expect(m.rideTracking, isFalse);
    });

    test('round trips all 12 module combinations', () {
      for (final community in CommunityMode.values) {
        for (final places in [false, true]) {
          for (final rideTracking in [false, true]) {
            final original = AppModules(
              community: community,
              places: places,
              rideTracking: rideTracking,
            );
            final roundTripped = ModuleGoals.from(original).applyTo(original);
            expect(roundTripped.community, original.community);
            expect(roundTripped.places, original.places);
            expect(roundTripped.rideTracking, original.rideTracking);
            expect(roundTripped.simple, original.simple);
          }
        }
      }
    });

    test('copyWith updates only specified fields', () {
      const base = ModuleGoals(
        tracking: true,
        connect: true,
        help: true,
        local: true,
      );
      final next = base.copyWith(local: false, connect: false);
      expect(next.tracking, isTrue);
      expect(next.connect, isFalse);
      expect(next.help, isTrue);
      expect(next.local, isFalse);
    });
  });
}
