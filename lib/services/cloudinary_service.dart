import 'dart:io';
import 'package:dio/dio.dart';
import '../config/constants.dart';

class CloudinaryService {
  late Dio _dio;

  CloudinaryService() {
    _dio = Dio(BaseOptions(
      connectTimeout: const Duration(seconds: AppConstants.apiTimeoutSeconds),
      receiveTimeout: const Duration(seconds: AppConstants.apiTimeoutSeconds),
    ));
  }

  /// Upload image to Cloudinary
  /// Returns the secure URL of the uploaded image
  Future<String> uploadImage(File imageFile, {String? folder}) async {
    try {
      final formData = FormData.fromMap({
        'file': await MultipartFile.fromFile(imageFile.path),
        'upload_preset': 'YOUR_UPLOAD_PRESET', // Configure in Cloudinary dashboard
        'folder': folder ?? 'manira-store',
      });

      final response = await _dio.post(
        'https://api.cloudinary.com/v1_1/${AppConstants.cloudinaryCloudName}/image/upload',
        data: formData,
      );

      if (response.statusCode == 200) {
        return response.data['secure_url'] as String;
      } else {
        throw 'Failed to upload image';
      }
    } catch (e) {
      rethrow;
    }
  }

  /// Upload multiple images
  Future<List<String>> uploadImages(
    List<File> imageFiles, {
    String? folder,
  }) async {
    try {
      final uploadedUrls = <String>[];

      for (final imageFile in imageFiles) {
        final url = await uploadImage(imageFile, folder: folder);
        uploadedUrls.add(url);
      }

      return uploadedUrls;
    } catch (e) {
      rethrow;
    }
  }

  /// Delete image from Cloudinary
  Future<void> deleteImage(String publicId) async {
    try {
      final formData = FormData.fromMap({
        'public_id': publicId,
        'api_key': AppConstants.cloudinaryApiKey,
      });

      final response = await _dio.post(
        'https://api.cloudinary.com/v1_1/${AppConstants.cloudinaryCloudName}/image/destroy',
        data: formData,
      );

      if (response.statusCode != 200) {
        throw 'Failed to delete image';
      }
    } catch (e) {
      rethrow;
    }
  }

  /// Generate optimized image URL
  static String generateOptimizedImageUrl(
    String publicId, {
    int? width,
    int? height,
    String quality = 'auto',
    String fetchFormat = 'auto',
  }) {
    final baseUrl = 'https://res.cloudinary.com/${AppConstants.cloudinaryCloudName}/image/upload';
    
    final transformations = <String>[];
    if (width != null) transformations.add('w_$width');
    if (height != null) transformations.add('h_$height');
    transformations.add('q_$quality');
    transformations.add('f_$fetchFormat');
    transformations.add('c_fill');

    final transformationString = transformations.join(',');
    return '$baseUrl/$transformationString/$publicId';
  }
}
