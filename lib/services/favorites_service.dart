import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class FavoritesService {
  FavoritesService._();

  static final _db = FirebaseFirestore.instance;
  static final _auth = FirebaseAuth.instance;

  static Future<List<String>> loadFavorites() async {
    final user = _auth.currentUser;
    if (user == null) return [];

    final doc = await _db.collection('users').doc(user.uid).get();
    final data = doc.data();

    if (data == null || data['favorites'] == null) return [];

    return List<String>.from(data['favorites']);
  }

  static Future<void> saveFavorites(List<String> ids) async {
    final user = _auth.currentUser;
    if (user == null) return;

    await _db.collection('users').doc(user.uid).set({
      'favorites': ids,
      'updatedAt': FieldValue.serverTimestamp(),
    }, SetOptions(merge: true));
  }
}