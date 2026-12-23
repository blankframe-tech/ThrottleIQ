import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/mockito.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:throttleiq/features/auth/presentation/providers/auth_provider.dart';
import 'package:throttleiq/features/forums/data/repositories/forum_repository.dart';
import 'package:throttleiq/features/forums/domain/entities/forum_post_entity.dart';
import 'package:throttleiq/features/forums/domain/entities/forum_reply_entity.dart';
import 'package:throttleiq/features/forums/presentation/providers/forum_providers.dart';
import 'package:throttleiq/features/forums/presentation/screens/forum_post_detail_screen.dart';
import 'package:throttleiq/features/forums/presentation/widgets/code_point_limit.dart';
import 'package:throttleiq/features/moderation/data/repositories/report_repository.dart';
import 'package:throttleiq/features/profile/presentation/providers/profile_providers.dart';
import 'package:throttleiq/l10n/app_localizations.dart';

class _User extends Mock implements User {
  @override
  String get uid => 'me';
}

class _Reports extends Mock implements ReportRepository {
  final sent = <(String, String, String)>[];

  @override
  Future<void> submitReport({
    required String reporterId,
    required String reportedId,
    required String contentType,
    required String contentId,
    required String reason,
    String? additionalDetails,
  }) async =>
      sent.add((reportedId, contentType, contentId));
}

class _Repo extends Mock implements ForumRepository {
  _Repo(this.postAuthor);
  final String postAuthor;
  final deletedReplies = <String>[];
  final _at = DateTime(2026, 10, 27);

  @override
  Future<ForumPostEntity?> getPost(
          {required String forumId, required String postId}) async =>
      ForumPostEntity(
          id: postId,
          forumId: forumId,
          userId: postAuthor,
          userName: 'Author',
          title: 'Chain slack?',
          body: 'How much?',
          createdAt: _at);

  @override
  Future<List<ForumReplyEntity>> getReplies(
          {required String forumId, required String postId}) async =>
      [
        for (final uid in ['other', 'me'])
          if (!deletedReplies.contains('r_$uid'))
            ForumReplyEntity(
                id: 'r_$uid',
                postId: postId,
                forumId: forumId,
                userId: uid,
                userName: uid,
                body: 'Reply by $uid',
                createdAt: _at),
      ];

  @override
  Future<void> deleteReply({
    required String forumId,
    required String postId,
    required String replyId,
  }) async =>
      deletedReplies.add(replyId);
}

void main() {
  Future<_Repo> pump(WidgetTester tester, {String postAuthor = 'other'}) async {
    SharedPreferences.setMockInitialValues({});
    final repo = _Repo(postAuthor);
    ForumRepository.instanceForTest = repo;
    await tester.pumpWidget(ProviderScope(
      overrides: [
        currentUserProvider.overrideWithValue(_User()),
        isAdminProvider.overrideWith((ref) async => false),
        blockedUsersProvider.overrideWith((ref) async => <String>{}),
        forumByIdProvider.overrideWith((ref, id) async => null),
      ],
      child: const MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: ForumPostDetailScreen(forumId: 'f1', postId: 'p1'),
      ),
    ));
    await tester.pumpAndSettle();
    return repo;
  }

  Future<void> openMenu(WidgetTester tester, String key) async {
    await tester.tap(find.byKey(Key(key)));
    await tester.pumpAndSettle();
  }

  testWidgets("another rider's post: Report and Block, no Delete",
      (tester) async {
    await pump(tester);
    await openMenu(tester, 'post_actions');
    expect(find.text('Report Post'), findsOneWidget);
    expect(find.text('Block User'), findsOneWidget);
    expect(find.text('Delete'), findsNothing);
  });

  testWidgets('own post: Delete only', (tester) async {
    await pump(tester, postAuthor: 'me');
    await openMenu(tester, 'post_actions');
    expect(find.text('Delete'), findsOneWidget);
    expect(find.text('Report Post'), findsNothing);
  });

  testWidgets("another rider's reply can be reported by its path",
      (tester) async {
    final reports = _Reports();
    ReportRepository.instanceForTest = reports;
    await pump(tester);
    await openMenu(tester, 'reply_actions_r_other');
    await tester.tap(find.text('Report'));
    await tester.pumpAndSettle();
    await tester.tap(find.byType(RadioListTile<String>).first);
    await tester.pumpAndSettle();
    final submit = find.byType(ElevatedButton);
    await tester.ensureVisible(submit);
    await tester.tap(submit);
    await tester.pumpAndSettle();
    expect(reports.sent,
        [('other', 'user', 'forums/f1/posts/p1/replies/r_other')]);
  });

  testWidgets('own reply can be deleted after confirming', (tester) async {
    final repo = await pump(tester);
    await openMenu(tester, 'reply_actions_r_me');
    await tester.tap(find.text('Delete'));
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(TextButton, 'Delete'));
    await tester.pumpAndSettle();
    expect(repo.deletedReplies, ['r_me']);
    expect(find.text('Reply by me'), findsNothing);
  });

  testWidgets('the composer clears the Android navigation bar', (tester) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    tester.view.padding = const FakeViewPadding(bottom: 48);
    addTearDown(tester.view.reset);
    await pump(tester);
    expect(tester.getBottomLeft(find.byIcon(Icons.send)).dy,
        lessThanOrEqualTo(844 - 48));
  });

  test('the field cap counts code points, as the rules do', () {
    const limit = CodePointLimit(4);
    final out = limit.formatEditUpdate(
        TextEditingValue.empty, const TextEditingValue(text: 'কিকিকি'));
    expect(out.text.runes.length, 4);
    expect(out.selection.baseOffset, out.text.length);
  });

  test('typing into a full field changes nothing', () {
    const full = TextEditingValue(
        text: 'abcd', selection: TextSelection.collapsed(offset: 2));
    expect(
        const CodePointLimit(4)
            .formatEditUpdate(full, const TextEditingValue(text: 'abXcd')),
        full);
  });
}
