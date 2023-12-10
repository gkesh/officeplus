import 'dart:convert';

import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:http/http.dart' as http;
import 'package:officeplus/src/auth/auth_controller.dart';
import 'package:officeplus/src/auth/auth_service.dart';

import '../models/subscription.dart';
import '../models/transaction.dart';
import '../routes.dart';

class PaymentService {
  final FlutterSecureStorage storage;
  final AuthController authController = AuthController(AuthService());

  PaymentService({
    this.storage = const FlutterSecureStorage()
  });

  Future<Transaction> executeCashPayment(Subscription subscription) async {
    final user = await authController.auth();
    if (user == null) {
      throw Exception('Failed to load user, please retry login!');
    }

    final String token = (await storage.read(key: "token"))!;

    // Persisting Subscription
    final subscriptionResponse = await http.post(
      Uri.parse(Routes.subscriptionApi),
      body: subscription.json(),
      headers: {
        'Authorization': 'Bearer $token'
      }
    );

    if (subscriptionResponse.statusCode == 201) {
      subscription = Subscription.fromJson(jsonDecode(subscriptionResponse.body)['subscription']);
      subscription.user = user;

      // Persisting transaction
      final transaction = Transaction(
        subscription: subscription,
        code: '${subscription.id}${DateTime.now().millisecondsSinceEpoch}',
        amount: subscription.total,
        state: TransactionState.pending,
        mode: TransactionMode.cash
      );

      final transactionResponse = await http.post(
        Uri.parse(Routes.transactionApi),
        body: transaction.json(),
        headers: {
          'Authorization': 'Bearer $token'
        }
      );

      if (transactionResponse.statusCode == 201) {
        return Transaction.fromJson(jsonDecode(transactionResponse.body)['transaction']);
      } else {
        throw Exception('Failed to create transaction entry for payment');
      }
    } else {
      throw Exception('Failed to create subscription, please contact support!');
    }
  }
}