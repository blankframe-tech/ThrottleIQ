import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:throttleiq/features/auth/presentation/providers/auth_provider.dart';
import 'package:throttleiq/features/moderation/presentation/widgets/report_bottom_sheet.dart';
import 'package:throttleiq/features/social/domain/entities/ride_comment_entity.dart';
import 'package:throttleiq/features/social/presentation/widgets/comment_menu.dart';
import 'package:throttleiq/l10n/app_localizations.dart';

class _Me extends Fake implements User {
  @override
  String get uid => 'me';
}

void main() {
  Widget menuFor(String author) => ProviderScope(
        overrides: [currentUserProvider.overrideWithValue(_Me())],
        child: MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Scaffold(
            body: CommentMenu(
              rideId: 'r1',
              comment: RideCommentEntity(
                  id: 'c1',
                  rideId: 'r1',
                  userId: author,
                  userName: author,
                  userPhotoUrl: '',
                  text: 'text',
                  createdAt: DateTime(2026, 12, 1)),
            ),
          ),
        ),
      );

  testWidgets('another rider\'s comment can be reported, by its path',
      (tester) async {
    await tester.pumpWidget(menuFor('stranger'));
    await tester.tap(find.byIcon(Icons.more_horiz));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Report'));
    await tester.pumpAndSettle();

    final sheet =
        tester.widget<ReportBottomSheet>(find.byType(ReportBottomSheet));
    expect(sheet.reportedId, 'stranger');
    // The deployed rules refuse any other type.
    expect(sheet.contentType, 'user');
    expect(sheet.contentId, 'rides/r1/comments/c1');
  });

  testWidgets('no menu on your own comment', (tester) async {
    await tester.pumpWidget(menuFor('me'));
    expect(find.byIcon(Icons.more_horiz), findsNothing);
  });
}
