import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:url_launcher/url_launcher.dart';
import '../config/constants.dart';

class AppHelpers {
  /// Generate WhatsApp deep link
  static String generateWhatsAppLink(String phone, String message) {
    // Normalize phone number
    String normalizedPhone = phone.replaceAll(RegExp(r'\D'), '');
    if (normalizedPhone.startsWith('0')) {
      normalizedPhone = '256${normalizedPhone.substring(1)}';
    } else if (!normalizedPhone.startsWith('256')) {
      normalizedPhone = '256$normalizedPhone';
    }
    
    final encodedMessage = Uri.encodeComponent(message);
    return '${AppConstants.whatsappBaseUrl}$normalizedPhone?text=$encodedMessage';
  }

  /// Open WhatsApp link
  static Future<bool> openWhatsApp(String phone, String message) async {
    final link = generateWhatsAppLink(phone, message);
    try {
      if (await canLaunchUrl(Uri.parse(link))) {
        return await launchUrl(Uri.parse(link), mode: LaunchMode.externalApplication);
      }
      return false;
    } catch (e) {
      return false;
    }
  }

  /// Copy text to clipboard
  static Future<void> copyToClipboard(
    BuildContext context,
    String text,
    String feedbackMessage,
  ) async {
    await Clipboard.setData(ClipboardData(text: text));
    
    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(feedbackMessage),
          duration: const Duration(seconds: 2),
          behavior: SnackBarBehavior.floating,
        ),
      );
    }
  }

  /// Show error snackbar
  static void showErrorSnackBar(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Colors.red,
        duration: const Duration(seconds: 3),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  /// Show success snackbar
  static void showSuccessSnackBar(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Colors.green,
        duration: const Duration(seconds: 2),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  /// Show info snackbar
  static void showInfoSnackBar(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Colors.blue,
        duration: const Duration(seconds: 2),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  /// Show confirmation dialog
  static Future<bool> showConfirmationDialog(
    BuildContext context, {
    required String title,
    required String message,
    String confirmText = 'Confirm',
    String cancelText = 'Cancel',
    bool isDangerous = false,
  }) async {
    final result = await showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        title: Text(title),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text(cancelText),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: isDangerous ? Colors.red : null,
            ),
            onPressed: () => Navigator.pop(context, true),
            child: Text(confirmText),
          ),
        ],
      ),
    );
    return result ?? false;
  }

  /// Check if device is in landscape mode
  static bool isLandscape(BuildContext context) {
    return MediaQuery.of(context).orientation == Orientation.landscape;
  }

  /// Check if device is mobile
  static bool isMobile(BuildContext context) {
    return MediaQuery.of(context).size.width < AppConstants.mobileBreakpoint;
  }

  /// Check if device is tablet
  static bool isTablet(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    return width >= AppConstants.mobileBreakpoint &&
        width < AppConstants.tabletBreakpoint;
  }

  /// Check if device is desktop
  static bool isDesktop(BuildContext context) {
    return MediaQuery.of(context).size.width >= AppConstants.tabletBreakpoint;
  }

  /// Get screen width
  static double getScreenWidth(BuildContext context) {
    return MediaQuery.of(context).size.width;
  }

  /// Get screen height
  static double getScreenHeight(BuildContext context) {
    return MediaQuery.of(context).size.height;
  }

  /// Get safe area padding
  static EdgeInsets getSafePadding(BuildContext context) {
    return MediaQuery.of(context).padding;
  }

  /// Get safe area viewInsets (for keyboard)
  static EdgeInsets getViewInsets(BuildContext context) {
    return MediaQuery.of(context).viewInsets;
  }

  /// Debounce function
  static Future<T> debounce<T>(
    Duration duration,
    Future<T> Function() callback,
  ) async {
    await Future.delayed(duration);
    return callback();
  }

  /// Generate order summary message for WhatsApp
  static String generateOrderSummary({
    required List<String> items,
    required double total,
    required String? buyerName,
  }) {
    final buffer = StringBuffer();
    
    if (buyerName != null && buyerName.isNotEmpty) {
      buffer.writeln('Hi, I would like to order from you.\n');
    } else {
      buffer.writeln('Hi, I would like to place an order.\n');
    }
    
    buffer.writeln('Items:');
    for (int i = 0; i < items.length; i++) {
      buffer.writeln('${i + 1}. ${items[i]}');
    }
    
    buffer.writeln('\nTotal: UGX ${total.toStringAsFixed(0)}');
    buffer.writeln('\nPlease confirm if this product is available.');
    
    return buffer.toString();
  }
}
