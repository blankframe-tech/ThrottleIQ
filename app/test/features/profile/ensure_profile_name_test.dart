import 'package:fake_cloud_firestore/fake_cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:throttleiq/features/profile/data/repositories/profile_repository.dart';

class _User extends Fake implements User {
  @override
  String get uid => 'u1';
  @override
  String? get displayName => 'Google Name';
  @override
  String? get photoURL => null;
  @override
  String? get email => null;
}

/// PR-6: signing in again must not undo a name changed in Edit profile.
void main() {
  Future<Object?> nameAfterSignIn(String saved) async {
    final db = FakeFirebaseFirestore();
    await db.doc('users/u1').set({'displayName': saved});
    await ProfileRepository.withFirestore(db).ensureProfile(_User());
    return (await db.doc('users/u1').get()).data()!['displayName'];
  }

  test('the saved name wins over the sign-in provider', () async {
    expect(await nameAfterSignIn('Chosen'), 'Chosen');
  });

  test('an empty saved name takes the provider name', () async {
    expect(await nameAfterSignIn(''), 'Google Name');
  });
}
