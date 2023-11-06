<?php

namespace App\Http\Controllers;

use App\Models\Invoice;
use App\Models\Location;
use App\Models\LocationState;
use App\Models\Message;
use App\Models\MessageType;
use App\Models\Subscription;
use App\Models\User;
use App\Models\UserType;
use Barryvdh\DomPDF\Facade\Pdf;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Facades\Validator;

class InvoiceController extends Controller
{
    public function list(array $extras = []) {
        $invoices = Invoice::where('user_id', Auth::user()->id)->orderBy('created_at', 'desc')->paginate(10);
        return view('pages.invoice', array_merge(['invoices' => $invoices], $extras));
    }

    public function listByUser() {
        $invoices = Invoice::with(['subscription' => ['location']])->whereHas('subscription', function($query) {
            $query->where('user_id', auth('api')->user()->id);
        })->orderBy('created_at', 'desc')->get();

        return response()->json($invoices);
    }

    /**
     * Display a listing of the resource.
     */
    public function index()
    {
        $users = User::where('type', UserType::MEMBER)->where('active', true)->get();
        $locations = Location::where('active', true)->where('state', LocationState::AVAILABLE)->get();

        return $this->list(['users'=> $users, 'locations'=> $locations]);
    }

    /**
     * Store a newly created resource in storage.
     */
    public function store(Request $request)
    {
        $messages = array();

        $validator = Validator::make($request->all(), [
            'clientId' => ['required','string'],
            'locationId' => ['required','string'],
            'duration' => ['required','string'],
            'durationUnit' => ['required','in:DAY,HOUR']
        ]);

        if ($validator->fails()) {
            foreach ($validator->errors()->all() as $error) {
                array_push($messages, new Message($error, MessageType::ERROR));
            }
        } else {
            try {
                // Setting location as occupied
                $location = Location::find($request->locationId);

                if (!$location) {
                    throw new \Error('Cannot find location with id: '.$request->locationId);
                }

                // Calculating total
                $rate = $request->durationUnit == 'HOUR' ? $location->rate_hourly : $location->rate_daily;
                $total = round(intval($request->duration) * $rate, 2);

                $location->state = LocationState::OCCUPIED;
                $location->save();

                $expiryDate = date_add(new \DateTime(), date_interval_create_from_date_string($request->duration.' '.strtolower($request->durationUnit)));

                $subscription = Subscription::create([
                    'user_id' => $request->clientId,
                    'location_id' => $request->locationId,
                    'duration' => $request->duration,
                    'duration_unit' => $request->durationUnit,
                    'active' => true,
                    'expiry_date' => $expiryDate,
                ]);

                $invoice = Invoice::create([
                    'user_id' => Auth::user()->id,
                    'subscription_id' => $subscription->id,
                    'paid' => false,
                    'total' => $total
                ]);

                array_push($messages, new Message('Invoice created successfully with the ID: '.$invoice->id, MessageType::SUCCESS));
            } catch (\Error $error) {
                array_push($messages, new Message('Failed with error: '.$error->getMessage(), MessageType::ERROR));
            }
        }

        $users = User::where('type', 'MEMBER');
        $locations = Location::where('active', true)->where('state', LocationState::AVAILABLE)->get();

        return $this->list(['messages' => $messages, 'users' => $users, 'locations'=> $locations]);
    }

    public function print(Request $request, string $invoiceId) {
        $messages = array();

        try {
            $invoice = Invoice::find($invoiceId);

            if (! $invoice) {
                throw new \Error('Cannot find invoice with ID: '.$invoiceId);
            }

            $pdf = Pdf::loadView('layouts.invoice', ['invoice'=> $invoice]);
            return $pdf->setPaper('a4', 'portrait')->download('invoice_'.$invoice->id.'_'.$invoice->subscription->user->phone.'.pdf');
        } catch (\Error $error) {
            array_push($messages, new Message('Failed with error: '.$error->getMessage(), MessageType::ERROR));


            $urlComponents =  explode('?', $request->session()->previousUrl());
            $url = '/invoices';

            if (count($urlComponents) > 1 && $urlComponents[1]) {
                $url .= '?'.$urlComponents[1];
            }

            return redirect($url)->with('messages', $messages);
        }
    }

    /**
     * Show the form for editing the specified resource.
     */
    public function edit(Request $request, string $invoiceId)
    {
        return view('pages.test', ['requestUrl' => $request->session()->previousUrl()]);
    }

    /**
     * Update the specified resource in storage.
     */
    public function update(Request $request, Invoice $invoice)
    {
        //
    }

    public function togglePaid(Request $request, string $invoiceId) {
        $messages = array();

        $invoice = Invoice::find($invoiceId);

        if (!$invoice) {
            array_push($messages, new Message('User with id '.$invoiceId.' not found in database', MessageType::ERROR));
        } else {
            try {
                $invoice->paid = !$invoice->paid;
                $messageState = $invoice->paid ? 'Paid': 'Unpaid';

                $invoice->save();

                array_push($messages, new Message('Marked invoice with id '.$invoiceId.' as '.$messageState, MessageType::SUCCESS));
            } catch (\Error $error) {
                array_push($messages, new Message('Failed with error: '.$error->getMessage(), MessageType::ERROR));
            }
        }

        $urlComponents =  explode('?', $request->session()->previousUrl());
        $url = '/invoices';

        if (count($urlComponents) > 1 && $urlComponents[1]) {
            $url .= '?'.$urlComponents[1];
        }

        return redirect($url)->with('messages', $messages);
    }

    /**
     * Remove the specified resource from storage.
     */
    public function destroy(Request $request, string $invoiceId) {
        $messages = array();

        try {
            $invoice = Invoice::find($invoiceId);

            if (!$invoice) {
                throw new \Error('Invoice with id '.$invoiceId.' not found!');
            }

            // Make location available
            $location = Location::find($invoice->subscription->location->id);

            if (!$location) {
                throw new \Error('Location with id '.$invoice->subscription->location->id.' not found!');
            }

            $location->state = 'AVAILABLE';
            $location->save();

            // Remove subscription
            $subscrpition = Subscription::find($invoice->subscription->id);

            if (!$subscrpition) {
                throw new \Error('Subscription with id '.$invoice->subscription->id.' not found!');
            }

            $subscrpition->delete();

            // Delete Invoice
            $invoice->delete();
        } catch (\Error $error) {
            array_push($messages, new Message($error->getMessage(),  MessageType::ERROR));
        }

        $urlComponents =  explode('?', $request->session()->previousUrl());
        $url = '/invoices';

        if (count($urlComponents) > 1 && $urlComponents[1]) {
            $url .= '?'.$urlComponents[1];
        }

        return redirect($url)->with('messages', $messages);
    }

    public function search(Request $request) {
        $messages = array();

        $keyword = $request->input('keyword');

        if (!$keyword || $keyword == '') {
            array_push($messages, new Message('Keyword for search cannot be empty', MessageType::ERROR));
            return redirect('/invoices')->with('messages', $messages);
        }

        $invoices = Invoice::whereHas('subscription', function ($query) use ($keyword) {
            $query->whereHas('user', function ($subQuery) use ($keyword) {
                $subQuery->where('phone', 'like', '%'.$keyword.'%')
                    ->orWhere('name', 'like', '%'.$keyword.'%');
            });
        })->paginate(10);

        if (!$invoices || $invoices->isEmpty()) {
            array_push($messages, new Message('No search results found!', MessageType::ERROR));
            return redirect('/invoices')->with('messages', $messages);
        }

        $users = User::where('type', 'MEMBER')->get();
        $locations = Location::where('active', true)->where('state', LocationState::AVAILABLE)->get();

        return view('pages.invoice', ['invoices'=> $invoices, 'users' => $users, 'locations' => $locations, 'messages'=> $messages]);
    }
}
