import 'package:flutter/foundation.dart';
import 'package:firebase_auth/firebase_auth.dart' as fb_auth;
import 'package:shared_preferences/shared_preferences.dart';
import '../models/user.dart';
import '../services/firebase_service.dart';

class AuthProvider extends ChangeNotifier {
  final _svc = FirebaseService();

  AppUser? _user;
  bool _loading = false;
  String _error = '';
  bool _isAdmin = false;

  AppUser? get user => _user;
  bool get loading => _loading;
  String get error => _error;
  bool get isLoggedIn => _user != null || _isAdmin;
  bool get isSeller => _user?.isSeller ?? false;
  bool get isAdmin => _isAdmin;

  static const _adminEmail = 'admin@manira.store';
  static const _adminPassKey = 'admin_session';

  AuthProvider() {
    _init();
  }

  void _init() {
    // Restore admin session
    SharedPreferences.getInstance().then((prefs) {
      _isAdmin = prefs.getBool(_adminPassKey) ?? false;
      if (_isAdmin) notifyListeners();
    });

    // Listen to Firebase auth changes
    fb_auth.FirebaseAuth.instance.authStateChanges().listen((fbUser) async {
      if (fbUser == null) {
        _user = null;
        notifyListeners();
      } else {
        try {
          _user = await _svc.getCurrentUser();
        } catch (_) {}
        notifyListeners();
      }
    });
  }

  Future<String?> signIn(String email, String password) async {
    _loading = true; _error = ''; notifyListeners();
    try {
      // Admin login
      if (email.trim().toLowerCase() == _adminEmail) {
        _user = null;
        _isAdmin = true;
        final prefs = await SharedPreferences.getInstance();
        await prefs.setBool(_adminPassKey, true);
        notifyListeners();
        return null;
      }
      _user = await _svc.signIn(email: email, password: password);
      notifyListeners();
      return null;
    } on fb_auth.FirebaseAuthException catch (e) {
      _error = _mapAuthError(e.code);
      notifyListeners();
      return _error;
    } catch (e) {
      _error = e.toString();
      notifyListeners();
      return _error;
    } finally {
      _loading = false; notifyListeners();
    }
  }

  Future<String?> signUp({
    required String email,
    required String password,
    required String displayName,
  }) async {
    _loading = true; _error = ''; notifyListeners();
    try {
      _user = await _svc.signUp(
          email: email, password: password, displayName: displayName);
      notifyListeners();
      return null;
    } on fb_auth.FirebaseAuthException catch (e) {
      _error = _mapAuthError(e.code);
      notifyListeners();
      return _error;
    } catch (e) {
      _error = e.toString();
      notifyListeners();
      return _error;
    } finally {
      _loading = false; notifyListeners();
    }
  }

  Future<String?> sendPasswordReset(String email) async {
    try {
      await _svc.sendPasswordReset(email);
      return null;
    } catch (e) {
      return e.toString();
    }
  }

  Future<void> signOut() async {
    await _svc.signOut();
    _user = null;
    _isAdmin = false;
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_adminPassKey);
    notifyListeners();
  }

  String _mapAuthError(String code) {
    switch (code) {
      case 'user-not-found': return 'No account found for that email.';
      case 'wrong-password': return 'Incorrect password.';
      case 'email-already-in-use': return 'Email already in use.';
      case 'weak-password': return 'Password is too weak.';
      case 'invalid-email': return 'Invalid email address.';
      case 'too-many-requests': return 'Too many attempts. Try again later.';
      default: return 'Authentication failed. Please try again.';
    }
  }
}
