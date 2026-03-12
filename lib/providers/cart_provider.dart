import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/cart_item.dart';

class CartProvider extends ChangeNotifier {
  static const _key = 'manira_cart';

  List<CartItem> _items = [];

  List<CartItem> get items => _items;
  int get itemCount => _items.length;
  int get totalQuantity => _items.fold(0, (s, i) => s + i.quantity);
  double get totalPrice => _items.fold(0.0, (s, i) => s + i.totalPrice);

  bool isInCart(String productId) =>
      _items.any((i) => i.productId == productId);

  CartItem? getItem(String productId) {
    try {
      return _items.firstWhere((i) => i.productId == productId);
    } catch (_) {
      return null;
    }
  }

  /// Items grouped by sellerId
  Map<String, List<CartItem>> get itemsBySeller {
    final map = <String, List<CartItem>>{};
    for (final item in _items) {
      map.putIfAbsent(item.sellerId, () => []).add(item);
    }
    return map;
  }

  CartProvider() {
    _load();
  }

  Future<void> _load() async {
    final prefs = await SharedPreferences.getInstance();
    final json = prefs.getString(_key);
    if (json != null) {
      try {
        _items = CartItem.listFromJson(json);
        notifyListeners();
      } catch (_) {}
    }
  }

  Future<void> _save() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_key, CartItem.listToJson(_items));
  }

  void addToCart(CartItem item) {
    final idx = _items.indexWhere((i) => i.productId == item.productId);
    if (idx >= 0) {
      _items[idx] = _items[idx].copyWith(
        quantity: _items[idx].quantity + item.quantity,
      );
    } else {
      _items = [..._items, item];
    }
    _save();
    notifyListeners();
  }

  void removeFromCart(String productId) {
    _items = _items.where((i) => i.productId != productId).toList();
    _save();
    notifyListeners();
  }

  void updateQuantity(String productId, int qty) {
    if (qty <= 0) {
      removeFromCart(productId);
      return;
    }
    final idx = _items.indexWhere((i) => i.productId == productId);
    if (idx >= 0) {
      _items[idx] = _items[idx].copyWith(quantity: qty);
      _save();
      notifyListeners();
    }
  }

  void clearCart() {
    _items = [];
    _save();
    notifyListeners();
  }
}
