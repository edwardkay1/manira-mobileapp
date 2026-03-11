import 'package:get/get.dart';
import '../models/seller.dart';
import '../services/firebase_service.dart';

class SellerProvider extends GetxController {
  final FirebaseService _firebaseService = FirebaseService();

  final Rx<Seller?> currentSeller = Rx<Seller?>(null);
  final RxList<Seller> sellers = RxList<Seller>([]);
  final RxBool isLoading = false.obs;
  final RxString errorMessage = ''.obs;

  /// Get seller by ID
  Future<Seller?> getSellerById(String sellerId) async {
    try {
      isLoading.value = true;
      errorMessage.value = '';

      final seller = await _firebaseService.getSeller(sellerId);
      if (seller != null) {
        currentSeller.value = seller;
      }
      return seller;
    } catch (e) {
      errorMessage.value = e.toString();
      return null;
    } finally {
      isLoading.value = false;
    }
  }

  /// Get all sellers
  Future<void> getSellers() async {
    try {
      isLoading.value = true;
      errorMessage.value = '';

      final fetchedSellers = await _firebaseService.getSellers();
      sellers.assignAll(fetchedSellers);
    } catch (e) {
      errorMessage.value = e.toString();
    } finally {
      isLoading.value = false;
    }
  }

  /// Create seller profile
  Future<Seller?> createSellerProfile(
    String userId,
    String shopName, {
    String? bio,
    String? location,
    String? phone,
  }) async {
    try {
      isLoading.value = true;
      errorMessage.value = '';

      final seller = await _firebaseService.createSellerProfile(
        userId,
        {
          'id': userId,
          'email': '', // Should be fetched from auth
          'shopName': shopName,
          'bio': bio,
          'location': location,
          'phone': phone,
          'logoUrl': null,
          'bannerUrl': null,
          'subscriptionStatus': 'free',
          'subscriptionEndDate': null,
          'isApproved': false,
          'createdAt': DateTime.now(),
        },
      );

      currentSeller.value = seller;
      return seller;
    } catch (e) {
      errorMessage.value = e.toString();
      return null;
    } finally {
      isLoading.value = false;
    }
  }

  /// Update seller profile
  Future<bool> updateSellerProfile(String sellerId, Map<String, dynamic> data) async {
    try {
      isLoading.value = true;
      errorMessage.value = '';

      await _firebaseService.updateSellerProfile(sellerId, data);

      // Update local seller
      if (currentSeller.value?.id == sellerId) {
        final updatedSeller = await _firebaseService.getSeller(sellerId);
        if (updatedSeller != null) {
          currentSeller.value = updatedSeller;
        }
      }

      return true;
    } catch (e) {
      errorMessage.value = e.toString();
      return false;
    } finally {
      isLoading.value = false;
    }
  }
}
