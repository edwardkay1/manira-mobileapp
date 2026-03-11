import 'dart:convert';

class CartItem {
  final String productId;
  final String productName;
  final double price;
  final String imageUrl;
  int quantity;
  final String sellerId;
  final String sellerName;
  final String? sellerPhone;

  CartItem({
    required this.productId,
    required this.productName,
    required this.price,
    required this.imageUrl,
    required this.quantity,
    required this.sellerId,
    required this.sellerName,
    this.sellerPhone,
  });

  double get totalPrice => price * quantity;

  CartItem copyWith({int? quantity}) => CartItem(
        productId: productId,
        productName: productName,
        price: price,
        imageUrl: imageUrl,
        quantity: quantity ?? this.quantity,
        sellerId: sellerId,
        sellerName: sellerName,
        sellerPhone: sellerPhone,
      );

  Map<String, dynamic> toJson() => {
        'productId': productId,
        'productName': productName,
        'price': price,
        'imageUrl': imageUrl,
        'quantity': quantity,
        'sellerId': sellerId,
        'sellerName': sellerName,
        'sellerPhone': sellerPhone,
      };

  factory CartItem.fromJson(Map<String, dynamic> json) => CartItem(
        productId: json['productId'],
        productName: json['productName'],
        price: (json['price'] ?? 0).toDouble(),
        imageUrl: json['imageUrl'] ?? '',
        quantity: json['quantity'] ?? 1,
        sellerId: json['sellerId'] ?? '',
        sellerName: json['sellerName'] ?? '',
        sellerPhone: json['sellerPhone'],
      );

  static List<CartItem> listFromJson(String source) =>
      (jsonDecode(source) as List).map((e) => CartItem.fromJson(e)).toList();

  static String listToJson(List<CartItem> items) =>
      jsonEncode(items.map((e) => e.toJson()).toList());
}
