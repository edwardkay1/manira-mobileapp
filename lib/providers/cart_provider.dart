import 'package:get/get.dart';
import '../models/cart_item.dart';
import '../services/local_storage_service.dart';

class CartProvider extends GetxController {
  final LocalStorageService _localStorageService = LocalStorageService();

  final RxList<CartItem> cartItems = RxList<CartItem>([]);
  final RxBool isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    loadCartItems();
  }

  /// Load cart items from local storage
  Future<void> loadCartItems() async {
    try {
      isLoading.value = true;
      final items = await _localStorageService.getCartItems();
      cartItems.assignAll(items);
    } catch (e) {
      print('Error loading cart: $e');
    } finally {
      isLoading.value = false;
    }
  }

  /// Add item to cart
  void addToCart(CartItem item) {
    final existingIndex = cartItems.indexWhere(
      (cartItem) => cartItem.productId == item.productId,
    );

    if (existingIndex >= 0) {
      // Update quantity if item already exists
      cartItems[existingIndex] = cartItems[existingIndex].copyWith(
        quantity: cartItems[existingIndex].quantity + item.quantity,
      );
    } else {
      // Add new item
      cartItems.add(item);
    }

    _saveCartToStorage();
  }

  /// Remove item from cart
  void removeFromCart(String productId) {
    cartItems.removeWhere((item) => item.productId == productId);
    _saveCartToStorage();
  }

  /// Update item quantity
  void updateQuantity(String productId, int newQuantity) {
    if (newQuantity <= 0) {
      removeFromCart(productId);
      return;
    }

    final index = cartItems.indexWhere((item) => item.productId == productId);
    if (index >= 0) {
      cartItems[index] = cartItems[index].copyWith(quantity: newQuantity);
      _saveCartToStorage();
    }
  }

  /// Clear cart
  void clearCart() {
    cartItems.clear();
    _localStorageService.clearCart();
  }

  /// Calculate total price
  double get totalPrice {
    return cartItems.fold(0, (sum, item) => sum + item.totalPrice);
  }

  /// Get cart item count
  int get itemCount => cartItems.length;

  /// Get total quantity of items
  int get totalQuantity {
    return cartItems.fold(0, (sum, item) => sum + item.quantity);
  }

  /// Group items by seller
  Map<String, List<CartItem>> get itemsByeller {
    final Map<String, List<CartItem>> grouped = {};
    for (var item in cartItems) {
      if (!grouped.containsKey(item.sellerId)) {
        grouped[item.sellerId] = [];
      }
      grouped[item.sellerId]!.add(item);
    }
    return grouped;
  }

  /// Save cart to local storage
  Future<void> _saveCartToStorage() async {
    await _localStorageService.saveCartItems(cartItems);
  }

  /// Check if product is in cart
  bool isInCart(String productId) {
    return cartItems.any((item) => item.productId == productId);
  }

  /// Get cart item by product ID
  CartItem? getCartItem(String productId) {
    try {
      return cartItems.firstWhere((item) => item.productId == productId);
    } catch (e) {
      return null;
    }
  }
}
