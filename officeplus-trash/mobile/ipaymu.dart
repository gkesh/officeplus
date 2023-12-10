/** Ipaymu Model

import 'dart:convert';

import 'package:crypto/crypto.dart' as crypto;
import 'package:intl/intl.dart';

class IPaymu {
  final String ipaymuVA;
  final String ipaymuApiKey;

  IPaymu({
    required this.ipaymuVA,
    required this.ipaymuApiKey
  });

  factory IPaymu.fromJson(Map<String, dynamic> json) {
    return IPaymu(
        ipaymuVA: json['ipaymu_va'],
        ipaymuApiKey: json['ipaymu_api_key']
    );
  }

  String _generateSignature(String requestBody) {
    String hashedRequestBody = (
        crypto.sha256.convert(
            utf8.encode(requestBody)
        ).toString()
    ).toLowerCase();

    String stringToSign = 'POST:$ipaymuVA:$hashedRequestBody:$ipaymuApiKey';
    final hmacSha256 = crypto.Hmac(crypto.sha256, utf8.encode(ipaymuApiKey));
    return hmacSha256.convert(utf8.encode(stringToSign)).toString();
  }

  Map<String, String> generateHeader(String requestBody) {
    return {
      'Content-Type': 'application/json',
      'va': ipaymuVA,
      'signature': _generateSignature(requestBody),
      'timestamp': DateFormat('yyyyMMddHHmmss').format(DateTime.now())
    };
  }
}

*/