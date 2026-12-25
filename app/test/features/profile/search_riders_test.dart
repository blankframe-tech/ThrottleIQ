import 'package:fake_cloud_firestore/fake_cloud_firestore.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:throttleiq/features/profile/data/repositories/profile_repository.dart';
import 'package:throttleiq/features/profile/domain/rider_names.dart';

void main() {
  late ProfileRepository repo;

  setUp(() async {
    final db = FakeFirebaseFirestore();
    repo = ProfileRepository.withFirestore(db);
    Future<void> rider(String uid, String name, String username,
            {String visibility = 'public', List<String>? keys}) =>
        db.doc('users/$uid').set({
          'displayName': name,
          'username': username,
          'usernameLower': username,
          'visibility': visibility,
          'nameSearch': keys ?? nameSearchKeys(name, null),
        });
    await rider('a', 'Abrar Shifa', 'rider_x1y2z3');
    await rider('b', 'Someone Else', 'abrar_fan');
    await rider('c', 'Abrar Hidden', 'hidden1', visibility: 'private');
    await rider('d', 'Junk Keys', 'junk1', keys: ['abrar']);
  });

  Future<List<String>> search(String q) async =>
      [for (final r in await repo.searchRiders(q)) r.uid];

  test('matches the username and the name, each rider once', () async {
    expect(await search('abrar'), ['b', 'a']);
    expect(await search('Shifa'), ['a']);
    expect(await search('rider_x1'), ['a']);
  });

  test('@ searches usernames only', () async {
    expect(await search('@abrar'), ['b']);
  });

  test('a changed name is found by the new one', () async {
    await repo.updateProfile(uid: 'a', displayName: 'Rahim', nickname: 'Turbo');
    expect(await search('rah'), ['a']);
    expect(await search('turb'), ['a']);
    expect(await search('shifa'), isEmpty);
  });
}
