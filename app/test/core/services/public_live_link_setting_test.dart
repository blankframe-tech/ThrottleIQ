import 'dart:convert';
import 'dart:io';

import 'package:fake_cloud_firestore/fake_cloud_firestore.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:throttleiq/core/i18n/locale_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:throttleiq/core/services/public_live_link_setting.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('the /r/@handle link is OFF by default (issues §90.D7)', () async {
    SharedPreferences.setMockInitialValues({});
    expect(await PublicLiveLinkSetting.currentKey('u1'), isNull);
  });

  test('the old password-less "on" flag does not turn the link on', () async {
    SharedPreferences.setMockInitialValues(
        {PublicLiveLinkSetting.legacyPrefsKey: true});
    expect(await PublicLiveLinkSetting.currentKey('u1'), isNull);
  });

  test('linkKey matches the viewer page (live-viewer.js linkKey)', () {
    // sha256("throttleiq-r:u1:hunter22"); the page must hash the same string.
    expect(PublicLiveLinkSetting.linkKey('u1', 'hunter22'),
        '7d4dbde7ff972b126dba87e79932c15e0a816c780197f45d7b65fd1feeca53ed');
  });

  test('enabling stores only the key, never the password', () async {
    SharedPreferences.setMockInitialValues({});
    // Exactly the 12-character minimum is accepted.
    await PublicLiveLinkSetting.enable(
        uid: 'u1',
        password: 'hunter22hunt',
        firestore: FakeFirebaseFirestore());
    expect(await PublicLiveLinkSetting.currentKey('u1'),
        PublicLiveLinkSetting.linkKey('u1', 'hunter22hunt'));
    final prefs = await SharedPreferences.getInstance();
    expect(prefs.getKeys().map(prefs.get).any((v) => '$v'.contains('hunter22')),
        isFalse);
  });

  test('another account on the same phone does not get the link', () async {
    SharedPreferences.setMockInitialValues({});
    await PublicLiveLinkSetting.enable(
        uid: 'u1',
        password: 'hunter22hunt',
        firestore: FakeFirebaseFirestore());
    expect(await PublicLiveLinkSetting.currentKey('u2'), isNull);
    expect(await PublicLiveLinkSetting.currentKey('u1'), isNotNull);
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
    expect(await PublicLiveLinkSetting.currentKey('u1'), isNull);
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

  test('disabling clears the old flag and leaves nothing on', () async {
    SharedPreferences.setMockInitialValues(
        {PublicLiveLinkSetting.legacyPrefsKey: true});
    await PublicLiveLinkSetting.disable(
        uid: 'u1', firestore: FakeFirebaseFirestore());
    expect(await PublicLiveLinkSetting.currentKey('u1'), isNull);
    final prefs = await SharedPreferences.getInstance();
    expect(prefs.containsKey(PublicLiveLinkSetting.legacyPrefsKey), isFalse);
  });

  group('the account keeps the key', () {
    const first = 'hunter22hunt', second = 'another-pass';
    final k1 = PublicLiveLinkSetting.linkKey('u1', first);
    final k2 = PublicLiveLinkSetting.linkKey('u1', second);
    late FakeFirebaseFirestore db;

    // A new phone, or this one after a reinstall: nothing stored locally.
    void freshPhone() => SharedPreferences.setMockInitialValues({});
    Future<bool> linkOpens(String key) async =>
        (await db.collection('handleLinks').doc(key).get()).exists;

    setUp(() {
      freshPhone();
      db = FakeFirebaseFirestore();
    });

    test('a new password opens the page before the first ride', () async {
      await PublicLiveLinkSetting.enable(
          uid: 'u1', password: first, firestore: db);
      final link = (await db.collection('handleLinks').doc(k1).get()).data()!;
      expect(link['uid'], 'u1');
      expect(link['active'], isFalse);
      expect(link['token'], isNull);
    });

    test('the same password again keeps the stored position', () async {
      await db
          .collection('handleLinks')
          .doc(k1)
          .set({'uid': 'u1', 'token': 't', 'active': true, 'lastLat': 23.7});
      await PublicLiveLinkSetting.enable(
          uid: 'u1', password: first, firestore: db);
      final link = (await db.collection('handleLinks').doc(k1).get()).data()!;
      expect(link['lastLat'], 23.7);
      expect(link['active'], isTrue);
    });

    test('a new password after a reinstall closes the old link', () async {
      await PublicLiveLinkSetting.enable(
          uid: 'u1', password: first, firestore: db);
      freshPhone();
      await PublicLiveLinkSetting.enable(
          uid: 'u1', password: second, firestore: db);
      expect(await linkOpens(k1), isFalse);
      expect(await linkOpens(k2), isTrue);
    });

    test('a reinstall shows the link as on, and off closes it', () async {
      await PublicLiveLinkSetting.enable(
          uid: 'u1', password: first, firestore: db);
      freshPhone();
      expect(await PublicLiveLinkSetting.sync(uid: 'u1', firestore: db), k1);
      expect(await PublicLiveLinkSetting.currentKey('u1'), k1);
      freshPhone();
      await PublicLiveLinkSetting.disable(uid: 'u1', firestore: db);
      expect(await linkOpens(k1), isFalse);
      expect(
          await PublicLiveLinkSetting.sync(uid: 'u1', firestore: db), isNull);
    });

    test('another rider on the same phone leaves the first one\'s link alone',
        () async {
      await PublicLiveLinkSetting.enable(
          uid: 'u1', password: first, firestore: db);
      await PublicLiveLinkSetting.enable(
          uid: 'u2', password: first, firestore: db);
      expect(await PublicLiveLinkSetting.currentKey('u1'), k1);
      expect(await linkOpens(k1), isTrue);
    });

    test('changed or turned off on another phone: this one follows', () async {
      await PublicLiveLinkSetting.enable(
          uid: 'u1', password: first, firestore: db);
      final record = db
          .collection('users')
          .doc('u1')
          .collection('private')
          .doc('liveLink');
      await record.set({'key': k2, 'on': true});
      expect(await PublicLiveLinkSetting.sync(uid: 'u1', firestore: db), k2);
      expect(await linkOpens(k1), isFalse);

      // Turned off offline: the delete is still owed.
      await db.collection('handleLinks').doc(k2).set({'uid': 'u1'});
      await record.set({'key': k2, 'on': false});
      expect(
          await PublicLiveLinkSetting.sync(uid: 'u1', firestore: db), isNull);
      expect(await PublicLiveLinkSetting.currentKey('u1'), isNull);
      expect(await linkOpens(k2), isFalse);
    });

    test('a link from an older version is recorded on the first sync',
        () async {
      SharedPreferences.setMockInitialValues(
          {PublicLiveLinkSetting.prefsKey: 'u1|$k1'});
      expect(await PublicLiveLinkSetting.sync(uid: 'u1', firestore: db), k1);
      freshPhone();
      expect(await PublicLiveLinkSetting.sync(uid: 'u1', firestore: db), k1);
    });

    test('no cloud: a password change fails, and sharing keeps the local key',
        () async {
      SharedPreferences.setMockInitialValues(
          {PublicLiveLinkSetting.prefsKey: 'u1|$k1'});
      // No Firebase app in this test, so every cloud call throws.
      await expectLater(
          PublicLiveLinkSetting.enable(uid: 'u1', password: second),
          throwsA(anything));
      expect(await PublicLiveLinkSetting.sync(uid: 'u1'), k1);
    });
  });
}
