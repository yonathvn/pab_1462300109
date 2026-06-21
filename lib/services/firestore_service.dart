import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../models/article_model.dart';

class FirestoreService {
  final _db = FirebaseFirestore.instance;

  String get _uid => FirebaseAuth.instance.currentUser!.uid;

  CollectionReference get _favRef =>
      _db.collection('users').doc(_uid).collection('favorites');

  CollectionReference get _userRef => _db.collection('users');

  // ── Profile ──────────────────────────────────────────────
  Future<void> saveUserProfile({
    required String uid,
    required String name,
    required String email,
    String instagram = '',
    String photoUrl = '',
  }) =>
      _userRef.doc(uid).set({
        'name': name,
        'email': email,
        'instagram': instagram,
        'photoUrl': photoUrl,
      }, SetOptions(merge: true));

  Future<Map<String, dynamic>?> getUserProfile() async {
    final doc = await _userRef.doc(_uid).get();
    return doc.data() as Map<String, dynamic>?;
  }

  // ── Favorites ─────────────────────────────────────────────
  Stream<QuerySnapshot> favoritesStream() => _favRef.snapshots();

  Future<void> addFavorite(Article article) =>
      _favRef.doc(article.id.toString()).set(article.toMap());

  Future<void> removeFavorite(int id) =>
      _favRef.doc(id.toString()).delete();

  Future<bool> isFavorite(int id) async {
    final doc = await _favRef.doc(id.toString()).get();
    return doc.exists;
  }
}