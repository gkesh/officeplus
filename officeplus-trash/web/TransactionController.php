<!--
app > Http > Controllers > TransactionController.php

public function ipaymuConfig() {
    return response()->json([
        'ipaymu_va' => env('IPAYMU_VA', null),
        'ipaymu_api_key' => env('IPAYMU_API_KEY', null)
    ]);
}

public function generateIpaymuSignature($jsonBody) {
    $va = env('IPAYMU_VA', null);
    $apiKey = env('IPAYMU_API_KEY', null);

    $requestBody  = strtolower(hash('sha256', $jsonBody));
    $stringToSign = strtoupper('POST') . ':' . $va . ':' . $requestBody . ':' . $apiKey;
    $signature    = hash_hmac('sha256', $stringToSign, $apiKey);
    $timestamp    = Date('YmdHis');

    return array(
        'Accept: application/json',
        'Content-Type: application/json',
        'va: ' . $va,
        'signature: ' . $signature,
        'timestamp: ' . $timestamp
    );
}

# Inside store() function
# Server side implementation of iPaymu config

// Call Payment API
// $url = env('IPAYMU_URL', null);
// $ch = curl_init($url);

// $body['product'] = $subscription->location->title;
// $body['amount'] = $request->amount;
// $body['qty'] = '1';
// $body['price'] = $request->amount;
// $body['buyerName'] = $subscription->user->name;
// $body['buyerPhone'] = $subscription->user->phone;
// $body['buyerEmail'] = $subscription->user->email;
// $body['notifyUrl']  = 'https://your-website.com/callback-url';

// $jsonBody = json_encode($body, JSON_UNESCAPED_SLASHES);
// $headers = $this->generateIpaymuSignature($jsonBody);

// curl_setopt($ch, CURLOPT_HEADER, false);
// curl_setopt($ch, CURLOPT_HTTPHEADER, $headers);

// curl_setopt($ch, CURLOPT_POST, count($body));
// curl_setopt($ch, CURLOPT_POSTFIELDS, $jsonBody);

// curl_setopt($ch, CURLOPT_RETURNTRANSFER, true);
// curl_setopt($ch, CURLOPT_SSL_VERIFYPEER, false);
// curl_setopt($ch, CURLOPT_SSL_VERIFYHOST, false);

// $err = curl_error($ch);
// $ret = curl_exec($ch);

// curl_close($ch);

// if($err) {
//     echo $err;
//     $message .= 'Failed with error: ' . $err;
//     return response()->json(['message' => $message], 500);
// } else {
//     $ret = json_decode($ret);
//     if($ret->Status == 200) {

//     } else {
//         echo $ret;
//     }
// }
-->