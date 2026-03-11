import 'package:url_launcher/url_launcher.dart';

class WhatsAppService {
  static String buildOrderMessage({
    required String sellerName,
    required String productName,
    required double price,
    required String productId,
  }) {
    final ugxPrice = price.toStringAsFixed(0).replaceAllMapped(
          RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
          (m) => '${m[1]},',
        );
    return 'Hi $sellerName, I\'m interested in the *$productName* (UGX $ugxPrice) I saw on Manira Market.\n\nLink: https://manira.store/product/$productId';
  }

  static String _normalizePhone(String phone) {
    String p = phone.replaceAll(RegExp(r'\D'), '');
    if (p.startsWith('0')) return '256${p.substring(1)}';
    if (!p.startsWith('256')) return '256$p';
    return p;
  }

  static Future<bool> openChat({
    required String phone,
    required String message,
  }) async {
    final p = _normalizePhone(phone);
    final encoded = Uri.encodeComponent(message);
    final uri = Uri.parse('https://wa.me/$p?text=$encoded');
    try {
      if (await canLaunchUrl(uri)) {
        return launchUrl(uri, mode: LaunchMode.externalApplication);
      }
      return false;
    } catch (_) {
      return false;
    }
  }

  /// Open WhatsApp for a product enquiry
  static Future<bool> orderProduct({
    required String sellerPhone,
    required String sellerName,
    required String productName,
    required double price,
    required String productId,
  }) {
    final msg = buildOrderMessage(
      sellerName: sellerName,
      productName: productName,
      price: price,
      productId: productId,
    );
    return openChat(phone: sellerPhone, message: msg);
  }
}
