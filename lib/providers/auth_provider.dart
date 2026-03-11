import 'package:get/get.dart';
import '../models/user.dart';
import '../services/firebase_service.dart';
import '../services/local_storage_service.dart';

class AuthProvider extends GetxController {
  final FirebaseService _firebaseService = FirebaseService();
  final LocalStorageService _localStorageService = LocalStorageService();

  final Rx<User?> currentUser = Rx<User?>(null);
  final RxBool isLoading = false.obs;
  final RxString errorMessage = ''.obs;

  @override
  void onInit() {
    super.onInit();
    _setupAuthListener();
  }

  void _setupAuthListener() {
    _firebaseService.authStateChanges.listen((user) {
      currentUser.value = user;
    });
  }

  /// Sign up with email and password
  Future<bool> signUpWithEmail({
    required String email,
    required String password,
    required String displayName,
  }) async {
    try {
      isLoading.value = true;
      errorMessage.value = '';

      final user = await _firebaseService.signUpWithEmail(
        email,
        password,
        displayName,
      );

      if (user != null) {
        currentUser.value = user;
        await _localStorageService.setUserId(user.id);
        return true;
      }
      return false;
    } catch (e) {
      errorMessage.value = e.toString();
      return false;
    } finally {
      isLoading.value = false;
    }
  }

  /// Sign in with email and password
  Future<bool> signInWithEmail({
    required String email,
    required String password,
  }) async {
    try {
      isLoading.value = true;
      errorMessage.value = '';

      final user = await _firebaseService.signInWithEmail(email, password);

      if (user != null) {
        currentUser.value = user;
        await _localStorageService.setUserId(user.id);
        return true;
      }
      return false;
    } catch (e) {
      errorMessage.value = e.toString();
      return false;
    } finally {
      isLoading.value = false;
    }
  }

  /// Sign out
  Future<void> signOut() async {
    try {
      isLoading.value = true;
      await _firebaseService.signOut();
      currentUser.value = null;
      await _localStorageService.clearUserData();
    } catch (e) {
      errorMessage.value = e.toString();
    } finally {
      isLoading.value = false;
    }
  }

  /// Check if user is logged in
  bool get isLoggedIn => currentUser.value != null;

  /// Check if user is seller
  bool get isSeller => currentUser.value?.isSeller ?? false;

  /// Check if user is admin
  bool get isAdmin => currentUser.value?.isAdmin ?? false;
}
