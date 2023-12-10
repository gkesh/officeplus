/** Fetch Ipaymu config from server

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

*/

/** Pushing ipaymu transactions

final ipaymu = await _fetchIPaymuConfig();
if (ipaymu == null) {
  throw Exception('Failed to fetch ipaymu config from server!');
}

final request = http.MultipartRequest(
    'POST',
    Uri.parse(Routes.ipaymuPaymentApi)
);

final Map<String, String> body = {
  'product[]': subscription.location!.title!,
  'qty[]': '1',
  'price[]':  subscription.total.toString(),
  'description[]': subscription.location!.description ?? '',
  'buyerName': user.name!,
  'buyerPhone': user.phone!,
  'buyerEmail': user.email!,
  'returnUrl': 'https://ipaymu.com/return',
  'notifyUrl': 'https://ipaymu.com/notify',
  'cancelUrl': 'https://ipaymu.com/cancel'
};

request.headers.addAll(ipaymu.generateHeader(jsonEncode(body)));
request.fields.addAll(body);

final response = await request.send();

if (response.statusCode == 200) {
  final paymentResponse = jsonDecode(await response.stream.bytesToString());

  // Transaction creation
  //...
} else {
  throw Exception('Failed to make IPaymu payment!');
}

*/