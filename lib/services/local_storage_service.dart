import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import '../models/cart_item.dart';

class LocalStorageService {
  static final LocalStorageService _instance = LocalStorageService._internal();
  late SharedPreferences _prefs;
  bool _initialized = false;

  factory LocalStorageService() {
    return _instance;
  }

  LocalStorageService._internal();

  Future<void> init() async {
    if (!_initialized) {
      _prefs = await SharedPreferences.getInstance();
      _initialized = true;
    }
  }

  // ========== General Methods ==========

  Future<void> setString(String key, String value) async {
    await _prefs.setString(key, value);
  }

  Future<String?> getString(String key) async {
    return _prefs.getString(key);
  }

  Future<void> setInt(String key, int value) async {
    await _prefs.setInt(key, value);
  }

  Future<int?> getInt(String key) async {
    return _prefs.getInt(key);
  }

  Future<void> setBool(String key, bool value) async {
    await _prefs.setBool(key, value);
  }

  Future<bool?> getBool(String key) async {
    return _prefs.getBool(key);
  }

  Future<void> setDouble(String key, double value) async {
    await _prefs.setDouble(key, value);
  }

  Future<double?> getDouble(String key) async {
    return _prefs.getDouble(key);
  }

  Future<void> remove(String key) async {
    await _prefs.remove(key);
  }

  Future<void> clear() async {
    await _prefs.clear();
  }

  // ========== Cart Methods ==========

  static const String _cartKey = 'cart_items';

  Future<void> saveCartItems(List<CartItem> items) async {
    final jsonList = items.map((item) => jsonEncode(item.toJson())).toList();
    await _prefs.setStringList(_cartKey, jsonList);
  }

  Future<List<CartItem>> getCartItems() async {
    final jsonList = _prefs.getStringList(_cartKey) ?? [];
    return jsonList
        .map((item) => CartItem.fromJson(jsonDecode(item) as Map<String, dynamic>))
        .toList();
  }

  Future<void> clearCart() async {
    await _prefs.remove(_cartKey);
  }

  // ========== User Preferences ==========

  static const String _userIdKey = 'user_id';
  static const String _authTokenKey = 'auth_token';
  static const String _userDataKey = 'user_data';
  static const String _sellerStatusKey = 'seller_status';

  Future<void> setUserId(String userId) async {
    await setString(_userIdKey, userId);
  }

  Future<String?> getUserId() async {
    return getString(_userIdKey);
  }

  Future<void> setAuthToken(String token) async {
    await setString(_authTokenKey, token);
  }

  Future<String?> getAuthToken() async {
    return getString(_authTokenKey);
  }

  Future<void> setUserData(Map<String, dynamic> userData) async {
    await setString(_userDataKey, jsonEncode(userData));
  }

  Future<Map<String, dynamic>?> getUserData() async {
    final jsonString = await getString(_userDataKey);
    if (jsonString != null) {
      return jsonDecode(jsonString) as Map<String, dynamic>;
    }
    return null;
  }

  Future<void> setSellerStatus(bool isSeller) async {
    await setBool(_sellerStatusKey, isSeller);
  }

  Future<bool> getSellerStatus() async {
    return await getBool(_sellerStatusKey) ?? false;
  }

  Future<void> clearUserData() async {
    await remove(_userIdKey);
    await remove(_authTokenKey);
    await remove(_userDataKey);
    await remove(_sellerStatusKey);
  }

  // ========== App Settings ==========

  static const String _themeModeKey = 'theme_mode';
  static const String _languageKey = 'language';
  static const String _firstLaunchKey = 'first_launch';

  Future<void> setThemeMode(String mode) async {
    await setString(_themeModeKey, mode);
  }

  Future<String?> getThemeMode() async {
    return getString(_themeModeKey);
  }

  Future<void> setLanguage(String language) async {
    await setString(_languageKey, language);
  }

  Future<String?> getLanguage() async {
    return getString(_languageKey);
  }

  Future<bool> isFirstLaunch() async {
    final isFirst = await getBool(_firstLaunchKey) ?? true;
    if (isFirst) {
      await setBool(_firstLaunchKey, false);
    }
    return isFirst;
  }

  // ========== Cache Methods ==========

  static const String _cachedProductsKey = 'cached_products';
  static const String _cachedSellersKey = 'cached_sellers';
  static const String _cacheTimestampKey = 'cache_timestamp_';

  Future<void> cacheProducts(List<Map<String, dynamic>> products) async {
    final jsonString = jsonEncode(products);
    await setString(_cachedProductsKey, jsonString);
    await setInt(_cacheTimestampKey + _cachedProductsKey, DateTime.now().millisecondsSinceEpoch);
  }

  Future<List<Map<String, dynamic>>?> getCachedProducts() async {
    final jsonString = await getString(_cachedProductsKey);
    if (jsonString != null) {
      final list = jsonDecode(jsonString) as List;
      return list.cast<Map<String, dynamic>>();
    }
    return null;
  }

  Future<void> cacheSellers(List<Map<String, dynamic>> sellers) async {
    final jsonString = jsonEncode(sellers);
    await setString(_cachedSellersKey, jsonString);
    await setInt(_cacheTimestampKey + _cachedSellersKey, DateTime.now().millisecondsSinceEpoch);
  }

  Future<List<Map<String, dynamic>>?> getCachedSellers() async {
    final jsonString = await getString(_cachedSellersKey);
    if (jsonString != null) {
      final list = jsonDecode(jsonString) as List;
      return list.cast<Map<String, dynamic>>();
    }
    return null;
  }

  Future<bool> isCacheExpired(String cacheKey, Duration cacheDuration) async {
    final timestamp = await getInt(_cacheTimestampKey + cacheKey);
    if (timestamp == null) return true;

    final cachedTime = DateTime.fromMillisecondsSinceEpoch(timestamp);
    return DateTime.now().difference(cachedTime) > cacheDuration;
  }

  Future<void> clearCache() async {
    await remove(_cachedProductsKey);
    await remove(_cachedSellersKey);
  }
}
