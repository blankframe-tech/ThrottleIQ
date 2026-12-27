import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:throttleiq/core/services/phone_country.dart';
import 'package:throttleiq/features/auth/presentation/providers/auth_provider.dart';
import 'package:throttleiq/features/forums/domain/entities/forum_entity.dart';
import 'package:throttleiq/features/forums/domain/forum_directory.dart';
import 'package:throttleiq/features/forums/presentation/providers/forum_providers.dart';
import 'package:throttleiq/features/forums/presentation/screens/new_forum_post_screen.dart';
import 'package:throttleiq/features/garage/presentation/providers/garage_provider.dart';
import 'package:throttleiq/l10n/app_localizations.dart';

class _FakeUser extends Fake implements User {
  @override
  String get uid => 'rider-1';
}

/// One page: write, pick a type and topics, share (owner, 2026-12-19).
void main() {
  group('forumPostTargets', () {
    test('no group lands in All Riders', () {
      final (home, alsoIn) = forumPostTargets(const []);
      expect(home, kAllRidersForumId);
      expect(alsoIn, isEmpty);
    });

    test('the first pick is home, the rest go in alsoIn', () {
      final (home, alsoIn) = forumPostTargets(const ['a', 'b', 'c']);
      expect(home, 'a');
      expect(alsoIn, ['b', 'c']);
    });

    test('All Riders and repeats are dropped, five at most', () {
      final (home, alsoIn) = forumPostTargets(
          [kAllRidersForumId, 'a', 'a', 'b', 'c', 'd', 'e', 'f']);
      expect(home, 'a');
      expect(alsoIn, ['b', 'c', 'd', 'e']);
    });
  });

  Future<void> pumpComposer(WidgetTester tester, {String? country}) async {
    tester.view.physicalSize = const Size(1080, 2400);
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          phoneCountryProvider.overrideWith((ref) async => country),
          currentUserProvider.overrideWithValue(_FakeUser()),
          activeBikeProvider.overrideWithValue(null),
          forumsForGarageProvider.overrideWith(
            (ref) async => [
              ForumEntity(
                id: 'honda__shine',
                type: ForumType.bikeModel,
                brand: 'Honda',
                displayName: 'Honda Shine',
                createdAt: DateTime(2026),
              ),
            ],
          ),
        ],
        child: const MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: NewForumPostScreen(),
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  testWidgets('opens on the title and body, with Others and the topic field', (
    tester,
  ) async {
    await pumpComposer(tester);
    expect(find.byKey(const Key('post_title')), findsOneWidget);
    expect(find.byKey(const Key('post_body')), findsOneWidget);
    expect(find.byKey(const Key('post_add_photo')), findsOneWidget);
    expect(find.byKey(const Key('post_type_others')), findsOneWidget);
    expect(find.byKey(const Key('post_topic_field')), findsOneWidget);
  });

  testWidgets('Share with an empty post shows the errors', (tester) async {
    await pumpComposer(tester);
    await tester.tap(find.byKey(const Key('post_share')));
    await tester.pumpAndSettle();
    expect(find.text('Title is required'), findsOneWidget);
  });

  testWidgets('keywords suggest topics; nothing is picked until tapped', (
    tester,
  ) async {
    await pumpComposer(tester);
    await tester.enterText(
      find.byKey(const Key('post_title')),
      'Yamaha oil leak',
    );
    await tester.pumpAndSettle();
    final yamaha = brandPaddockFor('Yamaha')!.slug;
    expect(find.byKey(Key('post_suggest_$yamaha')), findsOneWidget);
    expect(
      find.byKey(Key('post_suggest_${TopicBoard.oilReviews.slug}')),
      findsOneWidget,
    );
    expect(
      find.byKey(const Key('post_suggest_type_troubleshoot')),
      findsOneWidget,
    );
    expect(find.byKey(Key('post_topic_$yamaha')), findsNothing);

    await tester.ensureVisible(find.byKey(Key('post_suggest_$yamaha')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(Key('post_suggest_$yamaha')));
    await tester.pumpAndSettle();
    expect(find.byKey(Key('post_topic_$yamaha')), findsOneWidget);
    expect(find.byKey(Key('post_suggest_$yamaha')), findsNothing);
  });

  testWidgets('the topic field filters as you type and adds the pick', (
    tester,
  ) async {
    await pumpComposer(tester);
    final field = find.byKey(const Key('post_topic_field'));
    await tester.ensureVisible(field);
    await tester.tap(field);
    await tester.enterText(field, 'shi');
    await tester.pumpAndSettle();
    expect(find.text('Honda Shine'), findsOneWidget);
    expect(find.text('Yamaha'), findsNothing);
    await tester.tap(find.text('Honda Shine'));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('post_topic_honda__shine')), findsOneWidget);
  });

  testWidgets('Others selects alone and points at the topic field', (
    tester,
  ) async {
    await pumpComposer(tester);
    final others = find.byKey(const Key('post_type_others'));
    await tester.ensureVisible(others);
    await tester.tap(others);
    await tester.pumpAndSettle();
    expect(tester.widget<ChoiceChip>(others).selected, isTrue);
    expect(
      tester
          .widget<ChoiceChip>(find.byKey(const Key('post_type_general')))
          .selected,
      isFalse,
    );
    final field = tester.widget<TextField>(
      find.byKey(const Key('post_topic_field')),
    );
    expect(field.focusNode?.hasFocus, isTrue);
  });

  testWidgets('topic options prioritize local brands by phone country', (
    tester,
  ) async {
    await pumpComposer(tester, country: 'US');
    final field = find.byKey(const Key('post_topic_field'));
    await tester.ensureVisible(field);
    await tester.tap(field);
    await tester.enterText(field, 'ha');
    await tester.pumpAndSettle();

    expect(find.text('Harley-Davidson'), findsOneWidget);
    expect(find.text('Yamaha'), findsOneWidget);
    final harleyY = tester.getTopLeft(find.text('Harley-Davidson')).dy;
    final yamahaY = tester.getTopLeft(find.text('Yamaha')).dy;
    expect(harleyY, lessThan(yamahaY));
  });

  testWidgets('can search and pick a global brand paddock', (tester) async {
    await pumpComposer(tester, country: 'BD');
    final field = find.byKey(const Key('post_topic_field'));
    await tester.ensureVisible(field);
    await tester.tap(field);
    await tester.enterText(field, 'duc');
    await tester.pumpAndSettle();

    expect(find.text('Ducati'), findsOneWidget);
    await tester.tap(find.text('Ducati'));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('post_topic_ducati')), findsOneWidget);
  });
}
