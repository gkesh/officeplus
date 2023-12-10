<?php

namespace App\Http\Controllers;

use App\Models\Message;
use App\Models\MessageType;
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



    public function store(Request $request) {
        $message = '';

        $validator = Validator::make($request->all(), [
            'subscription_id' => ['required', 'string'],
            'state' => ['required', 'in:PAID,PENDING,FAILED,REFUNDED'],
            'mode'=> ['required', 'in:MIDTRANS,CREDIT,DEBIT,CASH'],
            'code' => ['required', 'string'],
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

                if (!$subscription) {
                    throw new \Error('Cannot find subscription with id: ' . $request->subscription_id);
                }

                $transaction = Transaction::create([
                    'subscription_id'=> $request->subscription_id,
                    'transaction_code' => $request->code,
                    'amount' => $request->amount,
                    'state' => $request->state,
                    'mode' => $request->mode
                ]);

                if ($request->mode != 'CASH') {
                    $subscription->active = true;
                    $subscription->save();
                }

                $transaction->subscription = $subscription;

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

    public function setPaid(Request $request, string $transactionId) {
        $messages = array();
        $transaction = Transaction::find($transactionId);

        if (!$transaction) {
            array_push($messages, new Message('Transaction with id '.$transactionId.' not found in database', MessageType::ERROR));
        } else {
            try {
                $subscription = Subscription::find($transaction->subscription_id);

                if (!$subscription) {
                    throw new \Error('Failed to find subscription for transaction: '.$transactionId);
                }

                $subscription->active = true;
                $subscription->save();

                $transaction->state = TransactionState::PAID;
                $transaction->save();

                array_push($messages, new Message('Transaction with id '.$transactionId.' set as paid', MessageType::SUCCESS));
            } catch (\Error $error) {
                array_push($messages, new Message('Failed with error: '.$error->getMessage(), MessageType::ERROR));
            }
        }

        $urlComponents =  explode('?', $request->session()->previousUrl());
        $url = '/transactions';

        if (count($urlComponents) > 1 && $urlComponents[1]) {
            $url .= '?'.$urlComponents[1];
        }

        return redirect($url)->with('messages', $messages);
    }

    public function setRefunded(Request $request, string $transactionId) {
        $messages = array();
        $transaction = Transaction::find($transactionId);

        if (!$transaction) {
            array_push($messages, new Message('Transaction with id '.$transactionId.' not found in database', MessageType::ERROR));
        } else {
            try {
                $subscription = Subscription::find($transaction->subscription_id);

                if (!$subscription) {
                    throw new \Error('Failed to find subscription for transaction: '.$transactionId);
                }

                $subscription->active = false;
                $subscription->save();

                $transaction->state = TransactionState::REFUNDED;
                $transaction->save();

                array_push($messages, new Message('Transaction with id '.$transactionId.' set as refunded', MessageType::SUCCESS));
            } catch (\Error $error) {
                array_push($messages, new Message('Failed with error: '.$error->getMessage(), MessageType::ERROR));
            }
        }

        $urlComponents =  explode('?', $request->session()->previousUrl());
        $url = '/transactions';

        if (count($urlComponents) > 1 && $urlComponents[1]) {
            $url .= '?'.$urlComponents[1];
        }

        return redirect($url)->with('messages', $messages);
    }
}
