import 'package:cloud_firestore/cloud_firestore.dart';

class Product {
  final String id;
  final String name;
  final String description;
  final double price;
  final String category;
  final String? brand;
  final String image;
  final List<String> images;
  final String sellerId;
  final String shopName;
  final String? sellerPhone;
  final bool isVerifiedSeller;
  final int stock;
  final double rating;
  final int reviews;
  final String status; // 'active' | 'inactive'
  final DateTime createdAt;

  const Product({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.category,
    this.brand,
    required this.image,
    this.images = const [],
    required this.sellerId,
    required this.shopName,
    this.sellerPhone,
    this.isVerifiedSeller = false,
    required this.stock,
    this.rating = 5.0,
    this.reviews = 0,
    this.status = 'active',
    required this.createdAt,
  });

  factory Product.fromFirestore(DocumentSnapshot doc) {
    final d = doc.data() as Map<String, dynamic>;
    return Product(
      id: doc.id,
      name: d['name'] ?? '',
      description: d['description'] ?? '',
      price: (d['price'] ?? 0).toDouble(),
      category: (d['category'] ?? '').toString().toLowerCase(),
      brand: d['brand'],
      image: d['image'] ?? '',
      images: List<String>.from(d['images'] ?? []),
      sellerId: d['sellerId'] ?? '',
      shopName: d['shopName'] ?? '',
      sellerPhone: d['sellerPhone'],
      isVerifiedSeller: d['isVerifiedSeller'] ?? false,
      stock: d['stock'] ?? 0,
      rating: (d['rating'] ?? 5).toDouble(),
      reviews: d['reviews'] ?? 0,
      status: d['status'] ?? 'active',
      createdAt: d['createdAt'] is Timestamp
          ? (d['createdAt'] as Timestamp).toDate()
          : DateTime.now(),
    );
  }

  Map<String, dynamic> toFirestore() => {
        'name': name,
        'description': description,
        'price': price,
        'category': category.toLowerCase(),
        'brand': brand,
        'image': image,
        'images': images,
        'sellerId': sellerId,
        'shopName': shopName,
        'sellerPhone': sellerPhone,
        'isVerifiedSeller': isVerifiedSeller,
        'stock': stock,
        'rating': rating,
        'reviews': reviews,
        'status': status,
        'createdAt': FieldValue.serverTimestamp(),
      };
}
