import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class AuthService {
  static final _auth = FirebaseAuth.instance;
  static final _db = FirebaseFirestore.instance;

  static Future<bool> register({
    required String name,
    required String email,
    required String password,
  }) async {
    try {
      final userCred = await _auth.createUserWithEmailAndPassword(
        email: email.trim(),
        password: password,
      );

      await userCred.user!.updateDisplayName(name.trim());

      await _db.collection('users').doc(userCred.user!.uid).set({
        'name': name.trim(),
        'email': email.trim(),
        'skinType': null,
        'goals': <String>[],
        'createdAt': Timestamp.now(),
        'updatedAt': Timestamp.now(),
      });

      return true;
    } catch (e) {
      return false;
    }
  }

  static Future<bool> login({
    required String email,
    required String password,
  }) async {
    try {
      await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      return true;
    } catch (e) {
      return false;
    }
  }

  static Future<void> logout() async {
    await _auth.signOut();
  }

  static bool isLoggedIn() {
    return _auth.currentUser != null;
  }

  static User? currentUser() {
    return _auth.currentUser;
  }
}