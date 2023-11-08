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

    public function store(Request $request) {
        $message = '';

        $validator = Validator::make($request->all(), [
            'subscription_id' => ['required', 'string'],
            'state' => ['required', 'in:PAID,PENDING,FAILED,REFUNDED'],
            'transaction_code'=> ['required', 'string'],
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
                $subscription = Subscription::find($request->subscription_id);

                if (! $subscription) {
                    throw new \Error('Cannot find subscription with id: ' . $request->subscription_id);
                }

                $transaction = Transaction::create([
                    'subscription_id'=> $request->subscription_id,
                    'state' => TransactionState::PAID,
                    'transaction_code' => $request->transaction_code,
                    'amount' => $request->amount,
                    'mode' => $request->mode
                ]);

                $message .= 'Successfully created transaction with id: ' . $transaction->id;
                return response()->json([
                    'message'=> $message,
                    'transaction' => $transaction
                ], 201);
            } catch (\Error $error) {
                $message .= 'Failed with error: ' . $error->getMessage();
                return response()->json(['message' => $message], 500);
            }
        }
    }
}
