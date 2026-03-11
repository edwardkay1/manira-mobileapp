import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart' as fb_auth;
import '../models/user.dart';
import '../models/product.dart';
import '../models/seller.dart';

class FirebaseService {
  static final FirebaseService _instance = FirebaseService._internal();
  factory FirebaseService() => _instance;
  FirebaseService._internal();

  final _auth = fb_auth.FirebaseAuth.instance;
  final _db = FirebaseFirestore.instance;

  // ── Auth ─────────────────────────────────────────────────────────────────

  Stream<fb_auth.User?> get authStateChanges => _auth.authStateChanges();

  fb_auth.User? get currentFirebaseUser => _auth.currentUser;

  Future<AppUser?> signUp({
    required String email,
    required String password,
    required String displayName,
  }) async {
    final cred = await _auth.createUserWithEmailAndPassword(
        email: email, password: password);
    await cred.user?.updateDisplayName(displayName);
    final uid = cred.user!.uid;
    await _db.collection('users').doc(uid).set({
      'email': email,
      'displayName': displayName,
      'isSeller': false,
      'createdAt': FieldValue.serverTimestamp(),
    });
    final snap = await _db.collection('users').doc(uid).get();
    return AppUser.fromFirestore(snap);
  }

  Future<AppUser?> signIn({
    required String email,
    required String password,
  }) async {
    final cred = await _auth.signInWithEmailAndPassword(
        email: email, password: password);
    final snap = await _db.collection('users').doc(cred.user!.uid).get();
    if (snap.exists) return AppUser.fromFirestore(snap);
    return null;
  }

  Future<void> sendPasswordReset(String email) =>
      _auth.sendPasswordResetEmail(email: email);

  Future<void> signOut() => _auth.signOut();

  Future<AppUser?> getCurrentUser() async {
    final user = _auth.currentUser;
    if (user == null) return null;
    final snap = await _db.collection('users').doc(user.uid).get();
    if (snap.exists) return AppUser.fromFirestore(snap);
    return null;
  }

  // ── Products ──────────────────────────────────────────────────────────────

  /// Home page: only active sellers' products
  Future<List<Product>> getActiveProducts({String? category, int limit = 40}) async {
    Query q = _db.collection('products').where('status', isEqualTo: 'active');
    if (category != null && category.isNotEmpty) {
      q = q.where('category', isEqualTo: category.toLowerCase());
    }
    q = q.orderBy('createdAt', descending: true).limit(limit);
    final snap = await q.get();

    final products = snap.docs.map((d) => Product.fromFirestore(d)).toList();

    // Filter out inactive sellers
    final sellerIds = products.map((p) => p.sellerId).toSet();
    final activeSellerIds = <String>{};
    for (final sid in sellerIds) {
      final sellerSnap = await _db.collection('sellers').doc(sid).get();
      if (sellerSnap.exists) {
        final seller = Seller.fromFirestore(sellerSnap);
        if (seller.isActive) activeSellerIds.add(sid);
      }
    }
    return products.where((p) => activeSellerIds.contains(p.sellerId)).toList();
  }

  /// Market page: all active products regardless of seller status
  Future<List<Product>> getAllProducts({String? category, int limit = 60}) async {
    Query q = _db.collection('products').where('status', isEqualTo: 'active');
    if (category != null && category.isNotEmpty) {
      q = q.where('category', isEqualTo: category.toLowerCase());
    }
    q = q.orderBy('createdAt', descending: true).limit(limit);
    final snap = await q.get();
    return snap.docs.map((d) => Product.fromFirestore(d)).toList();
  }

  Future<Product?> getProduct(String id) async {
    final snap = await _db.collection('products').doc(id).get();
    return snap.exists ? Product.fromFirestore(snap) : null;
  }

  Future<List<Product>> getSellerProducts(String sellerId) async {
    final snap = await _db
        .collection('products')
        .where('sellerId', isEqualTo: sellerId)
        .orderBy('createdAt', descending: true)
        .get();
    return snap.docs.map((d) => Product.fromFirestore(d)).toList();
  }

  Future<String> addProduct(Map<String, dynamic> data) async {
    final ref = await _db.collection('products').add(data);
    // Increment seller product count
    if (data['sellerId'] != null) {
      await _db.collection('sellers').doc(data['sellerId']).update({
        'productCount': FieldValue.increment(1),
      });
    }
    return ref.id;
  }

  Future<void> deleteProduct(String productId, String sellerId) async {
    await _db.collection('products').doc(productId).delete();
    await _db.collection('sellers').doc(sellerId).update({
      'productCount': FieldValue.increment(-1),
    });
  }

  // ── Sellers ───────────────────────────────────────────────────────────────

  Future<Seller?> getSeller(String id) async {
    final snap = await _db.collection('sellers').doc(id).get();
    return snap.exists ? Seller.fromFirestore(snap) : null;
  }

  Future<Seller?> getSellerByUserId(String userId) async {
    final snap = await _db
        .collection('sellers')
        .where('userId', isEqualTo: userId)
        .limit(1)
        .get();
    if (snap.docs.isEmpty) return null;
    return Seller.fromFirestore(snap.docs.first);
  }

  Future<void> updateSeller(String id, Map<String, dynamic> data) =>
      _db.collection('sellers').doc(id).update(data);
}
