import 'package:cloud_firestore/cloud_firestore.dart';

class Seller {
  final String id;
  final String email;
  final String shopName;
  final String? bio;
  final String? location;
  final String phone;
  final String? logoUrl;
  final String? bannerUrl;
  final String plan; // 'free' | 'pro'
  final DateTime? trialEndsAt;
  final DateTime? rentExpiresAt;
  final bool isApproved;
  final int productCount;
  final DateTime createdAt;

  const Seller({
    required this.id,
    required this.email,
    required this.shopName,
    this.bio,
    this.location,
    required this.phone,
    this.logoUrl,
    this.bannerUrl,
    this.plan = 'free',
    this.trialEndsAt,
    this.rentExpiresAt,
    this.isApproved = false,
    this.productCount = 0,
    required this.createdAt,
  });

  /// Seller is active if trial hasn't expired OR rentExpiresAt hasn't expired
  bool get isActive {
    final now = DateTime.now();
    final trialActive = trialEndsAt != null && trialEndsAt!.isAfter(now);
    final rentActive = rentExpiresAt != null && rentExpiresAt!.isAfter(now);
    return trialActive || rentActive;
  }

  bool get isPro => plan == 'pro';

  /// Free sellers can have max 5 products
  bool get canAddProduct => isPro || productCount < 5;

  factory Seller.fromFirestore(DocumentSnapshot doc) {
    final d = doc.data() as Map<String, dynamic>;
    return Seller(
      id: doc.id,
      email: d['email'] ?? '',
      shopName: d['shopName'] ?? '',
      bio: d['bio'],
      location: d['location'],
      phone: d['phone'] ?? '',
      logoUrl: d['logoUrl'],
      bannerUrl: d['bannerUrl'],
      plan: d['plan'] ?? 'free',
      trialEndsAt: d['trialEndsAt'] is Timestamp
          ? (d['trialEndsAt'] as Timestamp).toDate()
          : null,
      rentExpiresAt: d['rentExpiresAt'] is Timestamp
          ? (d['rentExpiresAt'] as Timestamp).toDate()
          : null,
      isApproved: d['isApproved'] ?? false,
      productCount: d['productCount'] ?? 0,
      createdAt: d['createdAt'] is Timestamp
          ? (d['createdAt'] as Timestamp).toDate()
          : DateTime.now(),
    );
  }
}
