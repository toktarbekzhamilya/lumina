import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class ProfileService {
  ProfileService._();

  static final _db = FirebaseFirestore.instance;
  static final _auth = FirebaseAuth.instance;

  static Future<void> saveProfile({
    required String name,
    required String? skinType,
    required List<String> goals,
  }) async {
    final user = _auth.currentUser;
    if (user == null) return;

    await user.updateDisplayName(name.trim());

    await _db.collection('users').doc(user.uid).set({
      'name': name.trim(),
      'email': user.email ?? '',
      'skinType': skinType,
      'goals': goals,
      'updatedAt': FieldValue.serverTimestamp(),
    }, SetOptions(merge: true));
  }

  static Future<Map<String, dynamic>?> loadProfile() async {
    final user = _auth.currentUser;
    if (user == null) return null;

    final doc = await _db.collection('users').doc(user.uid).get();

    if (!doc.exists) {
      return {
        'name': user.displayName ?? '',
        'email': user.email ?? '',
        'skinType': null,
        'goals': <String>[],
      };
    }

    final data = doc.data()!;
    return {
      'name': data['name'] ?? user.displayName ?? '',
      'email': data['email'] ?? user.email ?? '',
      'skinType': data['skinType'],
      'goals': data['goals'] ?? <String>[],
    };
  }
}