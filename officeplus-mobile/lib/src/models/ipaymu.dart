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

  String generateSignature(String requestBody) {
    String hashedRequestBody = (
        crypto.sha256.convert(
            utf8.encode(requestBody)
        ) as String
    ).toLowerCase();

    String stringToSign = 'POST:$ipaymuVA:$hashedRequestBody:$ipaymuApiKey';
    final hmacSha256 = crypto.Hmac(crypto.sha256, utf8.encode(ipaymuApiKey));
    return hmacSha256.convert(utf8.encode(stringToSign)) as String;
  }

  Object generateHeader(String signature) {
    return {
      'Content-Type': 'application/json',
      'va': ipaymuVA,
      'signature': signature,
      'timestamp': DateFormat('yyyyMMddHHmmss').format(DateTime.now())
    };
  }
}