import 'dart:convert';
import 'package:flutter_stripe/flutter_stripe.dart';
import 'package:http/http.dart' as http;

class StripeService {
  static const String apiUrl = 'https://api.stripe.com/v1';
  static const String publishableKey = String.fromEnvironment('STRIPE_PUBLISHABLE_KEY');
  // Demo only: in production, PaymentIntents must be created on a server, never with a secret key in the app.
  static const String secretKey = String.fromEnvironment('STRIPE_SECRET_KEY');

  static Future<void> initialize() async {
    Stripe.publishableKey = publishableKey;
  }

  static Future<Map<String, dynamic>> createPaymentIntent({
    required double amount,
    String currency = 'usd',
  }) async {
    try {
      final url = Uri.parse('$apiUrl/payment_intents');
      final response = await http.post(
        url,
        headers: {
          'Authorization': 'Bearer $secretKey',
          'Content-Type': 'application/x-www-form-urlencoded'
        },
        body: {
          'amount': (amount * 100).toInt().toString(), // Convert to cents
          'currency': currency,
          'payment_method_types[]': 'card',
        },
      );

      return jsonDecode(response.body);
    } catch (e) {
      throw Exception('Failed to create payment intent: $e');
    }
  }

  static Future<void> confirmPayment({
    required String paymentIntentClientSecret,
    required String name,
  }) async {
    try {
      await Stripe.instance.confirmPayment(
        paymentIntentClientSecret: paymentIntentClientSecret,
        data: PaymentMethodParams.card(
          paymentMethodData: PaymentMethodData(
            billingDetails: BillingDetails(
              name: name,
            ),
          ),
        ),
      );
    } catch (e) {
      throw Exception('Failed to confirm payment: $e');
    }
  }
}

