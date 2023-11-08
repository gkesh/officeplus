import 'dart:convert';

import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:http/http.dart' as http;
import 'package:officeplus/src/models/subscription.dart';

import '../models/ipaymu.dart';
import '../models/transaction.dart';
import '../routes.dart';

class PaymentService {
  final FlutterSecureStorage storage;

  PaymentService({
    this.storage = const FlutterSecureStorage()
  });

  Future<IPaymu> fetchIPaymuConfig() async {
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
    throw Exception("Failed to refresh token");
    }
  }

  Future<Transaction?> makeIPaymuPayment(Subscription subscription) async {
    return null;
  }

  Future<Transaction?> createTransaction(Transaction transaction) async {
    return null;
  }
}