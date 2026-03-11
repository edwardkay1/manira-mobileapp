import 'package:get/get.dart';
import '../models/product.dart';
import '../services/firebase_service.dart';

class ProductProvider extends GetxController {
  final FirebaseService _firebaseService = FirebaseService();

  final RxList<Product> products = RxList<Product>([]);
  final RxList<Product> filteredProducts = RxList<Product>([]);
  final RxBool isLoading = false.obs;
  final RxString errorMessage = ''.obs;
  final RxString searchQuery = ''.obs;
  final RxString selectedCategory = ''.obs;

  /// Get all products
  Future<void> getProducts() async {
    try {
      isLoading.value = true;
      errorMessage.value = '';

      final fetchedProducts = await _firebaseService.getProducts();
      products.assignAll(fetchedProducts);
      filteredProducts.assignAll(fetchedProducts);
    } catch (e) {
      errorMessage.value = e.toString();
    } finally {
      isLoading.value = false;
    }
  }

  /// Search products
  void searchProducts(String query) {
    searchQuery.value = query;
    _applyFilters();
  }

  /// Filter by category
  void filterByCategory(String category) {
    selectedCategory.value = category;
    _applyFilters();
  }

  /// Apply filters
  void _applyFilters() {
    List<Product> result = products;

    // Apply search filter
    if (searchQuery.value.isNotEmpty) {
      result = result
          .where((product) =>
              product.name.toLowerCase().contains(searchQuery.value.toLowerCase()) ||
              product.description.toLowerCase().contains(searchQuery.value.toLowerCase()))
          .toList();
    }

    // Apply category filter
    if (selectedCategory.value.isNotEmpty) {
      result = result
          .where((product) => product.category == selectedCategory.value)
          .toList();
    }

    filteredProducts.assignAll(result);
  }

  /// Get product by ID
  Future<Product?> getProductById(String productId) async {
    try {
      return await _firebaseService.getProduct(productId);
    } catch (e) {
      errorMessage.value = e.toString();
      return null;
    }
  }

  /// Get products by category
  Future<List<Product>> getProductsByCategory(String category) async {
    try {
      return await _firebaseService.getProductsByCategory(category);
    } catch (e) {
      errorMessage.value = e.toString();
      return [];
    }
  }

  /// Listen to products stream
  void listenToProducts() {
    _firebaseService.productsStream().listen(
      (fetchedProducts) {
        products.assignAll(fetchedProducts);
        _applyFilters();
      },
      onError: (error) {
        errorMessage.value = error.toString();
      },
    );
  }

  /// Clear filters
  void clearFilters() {
    searchQuery.value = '';
    selectedCategory.value = '';
    filteredProducts.assignAll(products);
  }
}
