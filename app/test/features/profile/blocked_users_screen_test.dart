import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:throttleiq/features/auth/presentation/providers/auth_provider.dart';
import 'package:throttleiq/features/profile/presentation/providers/profile_providers.dart';
import 'package:throttleiq/features/profile/presentation/screens/blocked_users_screen.dart';
import 'package:throttleiq/l10n/app_localizations.dart';
import 'package:throttleiq/l10n/app_localizations_en.dart';

/// PR-10: a blocked rider whose profile can't be read can still be unblocked.
void main() {
  testWidgets('unreadable and deleted profiles keep the Unblock button',
      (tester) async {
    await tester.pumpWidget(ProviderScope(
      overrides: [
        currentUserProvider.overrideWith((ref) => null),
        blockedUsersProvider.overrideWith((ref) async => {'hidden', 'gone'}),
        profileProvider.overrideWith((ref, uid) => uid == 'hidden'
            ? Stream.error(StateError('permission-denied'))
            : Stream.value(null)),
      ],
      child: const MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: BlockedUsersScreen(),
      ),
    ));
    await tester.pumpAndSettle();

    expect(find.text(AppLocalizationsEn().unblock), findsNWidgets(2));
  });
}
