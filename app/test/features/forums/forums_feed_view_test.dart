import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:throttleiq/features/auth/presentation/providers/auth_provider.dart';
import 'package:throttleiq/features/forums/data/repositories/forum_repository.dart';
import 'package:throttleiq/features/forums/domain/entities/forum_entity.dart';
import 'package:throttleiq/features/forums/domain/entities/forum_post_entity.dart';
import 'package:throttleiq/features/forums/domain/forum_directory.dart';
import 'package:throttleiq/features/forums/presentation/providers/forum_providers.dart';
import 'package:throttleiq/features/forums/presentation/screens/forums_home_screen.dart';
import 'package:throttleiq/l10n/app_localizations.dart';

ForumPostEntity post(
  String id,
  String forum,
  ForumPostType type, {
  int minute = 0,
}) =>
    ForumPostEntity(
      id: id,
      forumId: forum,
      userId: 'u',
      userName: 'Rider $id',
      title: 'Title $id',
      body: 'Body $id',
      createdAt: DateTime(2026, 10, 1, 0, 60 - minute),
      postType: type,
      authorBike: id == 'help' ? 'Yamaha MT-15 · 12,400 km' : null,
    );

ForumEntity forum(String id, String name, {String brand = ''}) => ForumEntity(
      id: id,
      type: brand.isEmpty ? ForumType.general : ForumType.bikeModel,
      brand: brand,
      displayName: name,
      createdAt: DateTime(2026),
    );

/// The Forums page (owner, 2026-12-19): recent posts first, no lenses,
/// suggestions after a few posts, a Post button.
void main() {
  final posts = [
    post('help', 'yamaha__mt_15', ForumPostType.troubleshoot, minute: 1),
    post('diy', 'maintenance', ForumPostType.diyGuide, minute: 2),
    post('chat', kAllRidersForumId, ForumPostType.general, minute: 3),
    post('late', 'maintenance', ForumPostType.general, minute: 4),
  ];
  final forums = {
    'yamaha__mt_15': forum('yamaha__mt_15', 'Yamaha MT-15', brand: 'yamaha'),
    'maintenance': forum('maintenance', 'Maintenance'),
  };

  Future<void> pump(
    WidgetTester tester, {
    List<ForumPostEntity>? list,
    List<ForumEntity> garage = const [],
  }) async {
    SharedPreferences.setMockInitialValues({});
    tester.view.physicalSize = const Size(1080, 2400);
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);
    final shown = list ?? posts;
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          currentUserProvider.overrideWithValue(null),
          forumPostsProvider(kAllRidersForumId).overrideWith(
            (ref) async => ForumPostsFirstPage(
              sourceIds: [kAllRidersForumId],
              page: ForumPostsPage(posts: shown, cursor: null, hasMore: false),
            ),
          ),
          forumPostsNotifierProvider(
            kAllRidersForumId,
          ).overrideWith((ref) => ForumPostsNotifier(ref, shown)),
          forumByIdProvider.overrideWith((ref, id) async => forums[id]),
          forumsForGarageProvider.overrideWith((ref) async => garage),
        ],
        child: const MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Scaffold(body: ForumsHomeScreen()),
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  testWidgets('opens on recent posts: no Pulse/Hubs switcher, no notice pin', (
    tester,
  ) async {
    await pump(tester);
    expect(find.byKey(const Key('forums_lens_toggle')), findsNothing);
    expect(find.byKey(const Key('pulse_pinned_notice')), findsNothing);
    expect(find.text('Title help'), findsOneWidget);
    expect(find.text('HELP NEEDED'), findsOneWidget);
    expect(find.text('Yamaha MT-15 · 12,400 km'), findsOneWidget);
    expect(find.byKey(const Key('forums_post_button')), findsOneWidget);
  });

  testWidgets('suggestions sit after the first three posts', (tester) async {
    await pump(tester);
    final third = tester.getTopLeft(find.text('Title chat')).dy;
    final suggestions =
        tester.getTopLeft(find.byKey(const Key('forums_suggestions'))).dy;
    expect(third, lessThan(suggestions));
    await tester.scrollUntilVisible(find.text('Title late'), 200);
    expect(
      tester.getTopLeft(find.byKey(const Key('forums_suggestions'))).dy,
      lessThan(tester.getTopLeft(find.text('Title late')).dy),
    );
    expect(find.byKey(const Key('topic_brands')), findsOneWidget);
    for (final b in kShownTopicBoards) {
      expect(find.byKey(Key('topic_${b.slug}')), findsOneWidget);
    }
    // Hidden in presentation only.
    expect(
      find.byKey(Key('topic_${TopicBoard.twoStrokeSmoke.slug}')),
      findsNothing,
    );
    expect(find.text('Rider clubs'), findsNothing);
  });

  testWidgets('a brand forum post is tagged in its brand colour', (
    tester,
  ) async {
    await pump(tester);
    final tag = tester.widget<Text>(find.text('Yamaha MT-15'));
    expect(tag.style?.color, Color(brandPaddockFor('Yamaha')!.accent));
    final plain = tester.widget<Text>(find.text('Maintenance').first);
    expect(plain.style?.color, isNot(Color(brandPaddockFor('Yamaha')!.accent)));
  });

  testWidgets('garage forums show as a compact strip', (tester) async {
    await pump(tester, garage: [forums['yamaha__mt_15']!]);
    expect(find.byKey(const Key('garage_hub_yamaha__mt_15')), findsOneWidget);
  });

  testWidgets('no posts: the empty line and the suggestions', (tester) async {
    await pump(tester, list: const []);
    expect(find.text('No posts yet. Tap Post to start one!'), findsOneWidget);
    expect(find.byKey(const Key('forums_suggestions')), findsOneWidget);
  });

  testWidgets('only a post still waiting to upload is labelled (#158)', (
    tester,
  ) async {
    final queued = ForumPostEntity(
      id: 'queued',
      forumId: 'maintenance',
      userId: 'u',
      userName: 'Me',
      title: 'Title queued',
      body: 'Body queued',
      createdAt: DateTime(2026, 10, 2),
      hasPendingWrites: true,
    );
    await pump(tester, list: [queued, ...posts]);
    final label = find.text('Waiting to upload');
    expect(label, findsOneWidget);
    expect(
      find.descendant(
        of: find.byKey(const Key('feed_post_queued')),
        matching: label,
      ),
      findsOneWidget,
    );
  });

  testWidgets('bookmarking a post puts it in Saved', (tester) async {
    await pump(tester);
    final bookmark = find.descendant(
      of: find.byKey(const Key('feed_post_diy')),
      matching: find.byIcon(Icons.bookmark_border),
    );
    await tester.tap(bookmark);
    await tester.pumpAndSettle();

    final savedChip = find.byKey(const Key('forums_saved'));
    await tester.ensureVisible(savedChip);
    await tester.pumpAndSettle();
    await tester.tap(savedChip);
    await tester.pumpAndSettle();
    expect(find.text('Title diy'), findsNWidgets(2)); // feed + sheet
  });
}
