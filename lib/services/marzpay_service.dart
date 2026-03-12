import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:cloud_firestore/cloud_firestore.dart';
import '../config/constants.dart';

class MarzPayService {
  /// Charge a phone number for subscription.
  /// Returns null on success, error message on failure.
  static Future<String?> chargeSubscription({
    required String phone,
    required String sellerId,
    required double amountUGX,
    required String network, // 'mtn' | 'airtel'
  }) async {
    try {
      final res = await http.post(
        Uri.parse(MarzPay.chargeEndpoint),
        headers: {
          'Authorization': 'Bearer ${MarzPay.apiKey}',
          'Content-Type': 'application/json',
        },
        body: jsonEncode({
          'phone': phone,
          'amount': amountUGX,
          'currency': AppInfo.currency,
          'network': network,
          'description': 'Manira Pro Subscription',
          'reference': sellerId,
        }),
      );

      final data = jsonDecode(res.body) as Map<String, dynamic>;

      if (res.statusCode == 200 && data['status'] == 'success') {
        // On success write rentExpiresAt to Firestore
        final expiresAt = DateTime.now().add(const Duration(days: 30));
        await FirebaseFirestore.instance
            .collection('sellers')
            .doc(sellerId)
            .update({
          'rentExpiresAt': Timestamp.fromDate(expiresAt),
          'plan': 'pro',
        });
        return null;
      }

      return data['message'] as String? ?? 'Payment failed.';
    } catch (e) {
      return e.toString();
    }
  }
}
