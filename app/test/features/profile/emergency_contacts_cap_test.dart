import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:fake_cloud_firestore/fake_cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:throttleiq/features/profile/presentation/providers/emergency_contacts_provider.dart';
import 'package:throttleiq/features/profile/presentation/widgets/settings_emergency_contacts_section.dart';
import 'package:throttleiq/l10n/app_localizations.dart';
import 'package:throttleiq/l10n/app_localizations_en.dart';

/// issues §123 C5: the crash-alert function texts only the first 5 contacts.
void main() {
  Future<FakeFirebaseFirestore> seedContacts(int count) async {
    final db = FakeFirebaseFirestore();
    final col = db.collection('users').doc('u').collection('emergencyContacts');
    for (var i = 0; i < count; i++) {
      await col.add({
        'name': 'c$i',
        'phone': '01$i',
        'email': null,
        'createdAt': Timestamp.now(),
      });
    }
    return db;
  }

  Future<void> pumpSection(
      WidgetTester tester, FakeFirebaseFirestore db) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          emergencyContactsNotifierProvider.overrideWith(
            (_) => EmergencyContactsNotifier('u', db),
          ),
        ],
        child: const MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Scaffold(
            body: SingleChildScrollView(
              child: SettingsEmergencyContactsSection(),
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  test('the sixth contact is refused and nothing is written', () async {
    final db = await seedContacts(maxEmergencyContacts - 1);
    final col = db.collection('users').doc('u').collection('emergencyContacts');
    final n = EmergencyContactsNotifier('u', db);
    await Future<void>.delayed(Duration.zero);
    await Future<void>.delayed(Duration.zero);

    expect(await n.addContact(name: 'fifth', phone: '015'), isTrue);
    expect(await n.addContact(name: 'sixth', phone: '016'), isFalse);
    expect((await col.get()).docs.length, maxEmergencyContacts);
  });

  test('new strings render their arguments', () {
    final en = AppLocalizationsEn();
    expect(en.emergencyContactsLimitReached(5), contains('5'));
    expect(en.emergencyContactsOverLimitNote(5), contains('5'));
    expect(en.liveGroupRideCardSemantics('Dhaka', 3), contains('Dhaka'));
  });

  testWidgets('at 5 contacts, Add is disabled and the screen explains why',
      (tester) async {
    final en = AppLocalizationsEn();
    final db = await seedContacts(maxEmergencyContacts);
    await pumpSection(tester, db);

    final addButton = tester.widget<TextButton>(
      find.ancestor(
        of: find.text(en.addAction),
        matching: find.byType(TextButton),
      ),
    );
    expect(addButton.onPressed, isNull);
    expect(
      find.text(en.emergencyContactsLimitReached(maxEmergencyContacts)),
      findsOneWidget,
    );
    expect(
      find.text(en.emergencyContactsOverLimitNote(maxEmergencyContacts)),
      findsNothing,
    );
  });

  testWidgets(
      'over 5 contacts, shows alert cap note, keeps Add disabled, and allows delete',
      (tester) async {
    final en = AppLocalizationsEn();
    final db = await seedContacts(maxEmergencyContacts + 1);
    await pumpSection(tester, db);

    final addButton = tester.widget<TextButton>(
      find.ancestor(
        of: find.text(en.addAction),
        matching: find.byType(TextButton),
      ),
    );
    expect(addButton.onPressed, isNull);
    expect(
      find.text(en.emergencyContactsOverLimitNote(maxEmergencyContacts)),
      findsOneWidget,
    );

    await tester.tap(find.byIcon(Icons.delete_outline).first);
    await tester.pumpAndSettle();

    expect(
      find.text(en.emergencyContactsOverLimitNote(maxEmergencyContacts)),
      findsNothing,
    );
    expect(
      find.text(en.emergencyContactsLimitReached(maxEmergencyContacts)),
      findsOneWidget,
    );
  });
}
