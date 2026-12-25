import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:throttleiq/core/i18n/locale_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:throttleiq/core/services/public_live_link_setting.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('the /r/@handle link is OFF by default (issues §90.D7)', () async {
    SharedPreferences.setMockInitialValues({});
    expect(await PublicLiveLinkSetting.isEnabled(), isFalse);
  });

  test('the old password-less "on" flag does not turn the link on', () async {
    SharedPreferences.setMockInitialValues(
        {PublicLiveLinkSetting.legacyPrefsKey: true});
    expect(await PublicLiveLinkSetting.isEnabled(), isFalse);
  });

  test('linkKey matches the viewer page (live-viewer.js linkKey)', () {
    // sha256("throttleiq-r:u1:hunter22"); the page must hash the same string.
    expect(PublicLiveLinkSetting.linkKey('u1', 'hunter22'),
        '7d4dbde7ff972b126dba87e79932c15e0a816c780197f45d7b65fd1feeca53ed');
  });

  test('enabling stores only the key, never the password', () async {
    SharedPreferences.setMockInitialValues({});
    // Exactly the 12-character minimum is accepted.
    await PublicLiveLinkSetting.enable(uid: 'u1', password: 'hunter22hunt');
    expect(await PublicLiveLinkSetting.currentKey('u1'),
        PublicLiveLinkSetting.linkKey('u1', 'hunter22hunt'));
    final prefs = await SharedPreferences.getInstance();
    expect(prefs.getKeys().map(prefs.get).any((v) => '$v'.contains('hunter22')),
        isFalse);
  });

  test('another account on the same phone does not get the link', () async {
    SharedPreferences.setMockInitialValues({});
    await PublicLiveLinkSetting.enable(uid: 'u1', password: 'hunter22hunt');
    expect(await PublicLiveLinkSetting.currentKey('u2'), isNull);
    expect(await PublicLiveLinkSetting.isEnabled('u1'), isTrue);
  });

  test('a key saved without an owner is claimed by the first reader', () async {
    SharedPreferences.setMockInitialValues(
        {PublicLiveLinkSetting.prefsKey: 'k'});
    expect(await PublicLiveLinkSetting.currentKey('u1'), 'k');
    expect(await PublicLiveLinkSetting.currentKey('u2'), isNull);
  });

  test('a password under 12 characters is refused', () async {
    SharedPreferences.setMockInitialValues({});
    await expectLater(
        PublicLiveLinkSetting.enable(uid: 'u1', password: 'eleven-char'),
        throwsArgumentError);
    expect(await PublicLiveLinkSetting.isEnabled(), isFalse);
  });

  test('the hints state the same minimum the code enforces', () {
    const min = '${PublicLiveLinkSetting.minPasswordLength}';
    for (final l in appSupportedLocales) {
      final arb = 'lib/l10n/app_${l.languageCode}.arb';
      final strings = jsonDecode(File(arb).readAsStringSync()) as Map;
      expect(strings['publicLiveLinkPasswordBody'], contains(min), reason: arb);
      expect(strings['publicLiveLinkPasswordTooShort'], contains(min),
          reason: arb);
    }
  });

  test('disabling with no link set needs no Firestore write', () async {
    SharedPreferences.setMockInitialValues(
        {PublicLiveLinkSetting.legacyPrefsKey: true});
    await PublicLiveLinkSetting.disable();
    expect(await PublicLiveLinkSetting.isEnabled(), isFalse);
  });

  test('forget drops the link key from the phone (Delete account)', () async {
    SharedPreferences.setMockInitialValues({
      PublicLiveLinkSetting.prefsKey: 'k',
      PublicLiveLinkSetting.legacyPrefsKey: true,
    });
    await PublicLiveLinkSetting.forget();
    final prefs = await SharedPreferences.getInstance();
    expect(prefs.containsKey(PublicLiveLinkSetting.prefsKey), isFalse);
    expect(prefs.containsKey(PublicLiveLinkSetting.legacyPrefsKey), isFalse);
  });
}
