import 'package:flutter/foundation.dart';
import '../models/product.dart';
import '../services/firebase_service.dart';

class ProductProvider extends ChangeNotifier {
  final _svc = FirebaseService();

  List<Product> _all = [];
  List<Product> _filtered = [];
  bool _loading = false;
  String _error = '';
  String _search = '';
  String _category = '';

  List<Product> get products => _filtered;
  bool get loading => _loading;
  String get error => _error;
  String get search => _search;
  String get category => _category;

  Future<void> fetchAll({bool activeOnly = false}) async {
    _loading = true;
    _error = '';
    notifyListeners();
    try {
      _all = activeOnly
          ? await _svc.getActiveProducts()
          : await _svc.getAllProducts();
      _apply();
    } catch (e) {
      _error = e.toString();
    } finally {
      _loading = false;
      notifyListeners();
    }
  }

  void setSearch(String q) {
    _search = q;
    _apply();
    notifyListeners();
  }

  void setCategory(String cat) {
    _category = cat;
    _apply();
    notifyListeners();
  }

  void clearFilters() {
    _search = '';
    _category = '';
    _apply();
    notifyListeners();
  }

  void _apply() {
    var result = _all;
    if (_search.isNotEmpty) {
      final q = _search.toLowerCase();
      result = result
          .where((p) =>
              p.name.toLowerCase().contains(q) ||
              (p.brand?.toLowerCase().contains(q) ?? false) ||
              p.shopName.toLowerCase().contains(q) ||
              p.category.toLowerCase().contains(q))
          .toList();
    }
    if (_category.isNotEmpty) {
      result = result
          .where((p) => p.category.toLowerCase() == _category.toLowerCase())
          .toList();
    }
    _filtered = result;
  }

  Future<Product?> getById(String id) async {
    try {
      return await _svc.getProduct(id);
    } catch (_) {
      return null;
    }
  }
}
