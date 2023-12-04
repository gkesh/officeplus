<?php

namespace App\Http\Controllers;

use App\Models\Subscription;
use App\Models\Transaction;
use App\Models\TransactionState;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Validator;

class TransactionController extends Controller
{
    public function list(array $extras = []) {
        $transactions = Transaction::orderBy('created_at', 'desc')->paginate(10);
        return view('pages.transaction', array_merge(['transactions' => $transactions], $extras));
    }

    public function index() {
        return $this->list();
    }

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

    public function store(Request $request) {
        $message = '';

        $validator = Validator::make($request->all(), [
            'subscription_id' => ['required', 'string'],
            'state' => ['required', 'in:PAID,PENDING,FAILED,REFUNDED'],
            'mode'=> ['required', 'in:IPAYMU,CREDIT,DEBIT,EMPLOYEE_CREDIT'],
            'amount' => ['required'],
        ]);

        if ($validator->fails()) {
            foreach ($validator->errors()->all() as $error) {
                $message .= $error .'\n';
                return response()->json(['message' => $message], 500);
            }
        } else {
            try {
                $subscription = Subscription::with(['location', 'user'])->where('id', '=', $request->subscription_id)->first();

                if (! $subscription) {
                    throw new \Error('Cannot find subscription with id: ' . $request->subscription_id);
                }

                $transaction = Transaction::create([
                    'subscription_id'=> $request->subscription_id,
                    'state' => TransactionState::PAID,
                    'transaction_code' => strval(mt_rand(1000000, 9999999)),
                    'amount' => $request->amount,
                    'mode' => $request->mode
                ]);

                $subscription->active = true;
                $subscription->save();

                $message .= 'Successfully created transaction with id: ' . $transaction->id;
                return response()->json([
                    'message'=> $message,
                    'transaction' => $transaction
                ], 201);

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
            } catch (\Error $error) {
                $message .= 'Failed with error: ' . $error->getMessage();
                return response()->json(['message' => $message], 500);
            }
        }
    }

    public function finish(Request $request) {

    }
}
