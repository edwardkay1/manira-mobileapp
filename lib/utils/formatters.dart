import 'package:intl/intl.dart';

class Formatters {
  /// Format price in Uganda shilling (UGX)
  static String formatPrice(double price) {
    final formatter = NumberFormat('#,##0', 'en_US');
    return 'UGX ${formatter.format(price)}';
  }

  /// Format currency without symbol
  static String formatCurrency(double amount) {
    final formatter = NumberFormat('#,##0.00', 'en_US');
    return formatter.format(amount);
  }

  /// Format phone number to +256XXXXXXXXX format
  static String formatPhoneNumber(String phone) {
    // Remove all non-digit characters
    final digits = phone.replaceAll(RegExp(r'\D'), '');
    
    if (digits.startsWith('0')) {
      return '+256${digits.substring(1)}';
    } else if (digits.startsWith('256')) {
      return '+$digits';
    } else if (digits.length == 9) {
      return '+256$digits';
    }
    
    return phone; // Return as-is if format doesn't match
  }

  /// Format date to readable format
  static String formatDate(DateTime date) {
    final formatter = DateFormat('MMM d, yyyy');
    return formatter.format(date);
  }

  /// Format date with time
  static String formatDateTime(DateTime dateTime) {
    final formatter = DateFormat('MMM d, yyyy • h:mm a');
    return formatter.format(dateTime);
  }

  /// Format date to relative time (e.g., "2 hours ago")
  static String formatRelativeTime(DateTime dateTime) {
    final now = DateTime.now();
    final difference = now.difference(dateTime);

    if (difference.inDays > 365) {
      return '${(difference.inDays / 365).floor()} year${(difference.inDays / 365).floor() > 1 ? 's' : ''} ago';
    } else if (difference.inDays > 30) {
      return '${(difference.inDays / 30).floor()} month${(difference.inDays / 30).floor() > 1 ? 's' : ''} ago';
    } else if (difference.inDays > 0) {
      return '${difference.inDays} day${difference.inDays > 1 ? 's' : ''} ago';
    } else if (difference.inHours > 0) {
      return '${difference.inHours} hour${difference.inHours > 1 ? 's' : ''} ago';
    } else if (difference.inMinutes > 0) {
      return '${difference.inMinutes} minute${difference.inMinutes > 1 ? 's' : ''} ago';
    } else {
      return 'just now';
    }
  }

  /// Format large numbers (e.g., 1000 -> 1K)
  static String formatLargeNumber(int number) {
    if (number >= 1000000) {
      return '${(number / 1000000).toStringAsFixed(1)}M';
    } else if (number >= 1000) {
      return '${(number / 1000).toStringAsFixed(1)}K';
    } else {
      return number.toString();
    }
  }

  /// Capitalize first letter of a string
  static String capitalize(String text) {
    if (text.isEmpty) return text;
    return text[0].toUpperCase() + text.substring(1);
  }

  /// Truncate text with ellipsis
  static String truncate(String text, int maxLength) {
    if (text.length <= maxLength) return text;
    return '${text.substring(0, maxLength)}...';
  }

  /// Format percentage
  static String formatPercentage(double value) {
    return '${(value * 100).toStringAsFixed(1)}%';
  }

  /// Format rating (e.g., 4.5 out of 5)
  static String formatRating(double rating) {
    return rating.toStringAsFixed(1);
  }

  /// Format subscription status to readable text
  static String formatSubscriptionStatus(String status) {
    const statusMap = {
      'free': 'Free Plan',
      'rent': 'Rent Plan',
      'premium': 'Premium Plan',
      'enterprise': 'Enterprise Plan',
    };
    return statusMap[status] ?? status;
  }
}
