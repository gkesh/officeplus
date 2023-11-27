import 'dart:convert';

import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:http/http.dart' as http;
import 'package:officeplus/src/auth/auth_controller.dart';
import 'package:officeplus/src/auth/auth_service.dart';

import '../models/subscription.dart';
import '../models/ipaymu.dart';
import '../models/transaction.dart';
import '../routes.dart';

class PaymentService {
  final FlutterSecureStorage storage;
  final AuthController authController = AuthController(AuthService());

  PaymentService({
    this.storage = const FlutterSecureStorage()
  });

  Future<IPaymu?> _fetchIPaymuConfig() async {
    final String token = (await storage.read(key: "token"))!;
    final response = await http.get(
      Uri.parse("${Routes.transactionApi}/ipaymu-config"),
      headers:{
        'Authorization': 'Bearer $token'
      }
    );

    if (response.statusCode == 200) {
      return IPaymu.fromJson(jsonDecode(response.body));
    } else {
      return null;
    }
  }

  Future<Transaction> executeIPaymuPayment(Subscription subscription) async {
    final user = await authController.auth();
    if (user == null) {
      throw Exception('Failed to load user, please retry login!');
    }

    final ipaymu = await _fetchIPaymuConfig();
    if (ipaymu == null) {
      throw Exception('Failed to fetch ipaymu config from server!');
    }

    final request = http.MultipartRequest(
        'POST',
        Uri.parse(Routes.ipaymuDirectPaymentApi)
    );
    
    final Map<String, String> body = {
      'name': user.name!,
      'phone': user.phone!,
      'email': user.email!,
      'amount': subscription.total.toString(),
      'notifyUrl': '',
      'expired': '24',
      'expiredType': 'hours',
      'paymentMethod': 'va',
      'paymentChannel': 'bri'
    };

    request.headers.addAll(ipaymu.generateHeader(jsonEncode(body)));
    request.fields.addAll(body);

    final response = await request.send();

    if (response.statusCode == 200) {
      final paymentResponse = jsonDecode(await response.stream.bytesToString());
      final String token = (await storage.read(key: "token"))!;

      // Persisting Subscription
      final subscriptionResponse = await http.post(
        Uri.parse(Routes.subscriptionApi),
        body: subscription.json(),
        headers: {
          'Authorization': 'Bearer $token'
        }
      );

      if (subscriptionResponse.statusCode == 200) {
        subscription = Subscription.fromJson(jsonDecode(subscriptionResponse.body));
        subscription.user = user;

        // Persisting transaction
        final transaction = Transaction(
          subscription: subscription,
          code: paymentResponse["Data"]["TransactionId"],
          amount: subscription.total,
          mode: TransactionMode.ipaymu,
          state: TransactionState.paid
        );

        final transactionResponse = await http.post(
          Uri.parse(Routes.transactionApi),
          body: transaction.json(),
          headers: {
            'Authorization': 'Bearer $token'
          }
        );

        if (transactionResponse.statusCode == 200) {
          return Transaction.fromJson(jsonDecode(transactionResponse.body));
        } else {
          throw Exception('Failed to create transaction entry for payment');
        }
      } else {
        throw Exception('Failed to create subscription, please contact support!');
      }
    } else {
      print(await response.stream.bytesToString());
      throw Exception('Failed to make IPaymu payment!');
    }
  }
}