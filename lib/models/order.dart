import 'cart_item.dart';

class AppOrder {
  final String id;
  final String buyerName;
  final String sellerId;
  final String sellerName;
  final String sellerPhone;
  final List<CartItem> items;
  final double total;
  final String status;
  final DateTime createdAt;

  const AppOrder({
    required this.id,
    required this.buyerName,
    required this.sellerId,
    required this.sellerName,
    required this.sellerPhone,
    required this.items,
    required this.total,
    this.status = 'pending',
    required this.createdAt,
  });
}
