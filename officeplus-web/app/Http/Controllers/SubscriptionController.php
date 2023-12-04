<?php

namespace App\Http\Controllers;
use App\Models\Location;
use App\Models\LocationState;
use App\Models\Subscription;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Validator;

class SubscriptionController extends Controller
{
    public function listByUser() {
        $subscriptions = Subscription::with(['location' => ['devices']])
                            ->where('user_id', auth('api')->user()->id)
                            ->where('active', true)
                            ->get();
        return response()->json($subscriptions);
    }

    public function store(Request $request) {
        $message = '';

        $validator = Validator::make($request->all(), [
            'location_id' => ['required', 'string'],
            'duration' => ['required', 'string'],
            'duration_unit' => ['required','in:DAY,HOUR'],
        ]);

        if ($validator->fails()) {
            foreach ($validator->errors()->all() as $error) {
                $message .= $error .'\n';
                return response()->json(['message' => $message], 500);
            }
        } else {
            try {
                $location = Location::find($request->location_id);

                if (!$location) {
                    throw new \Error('Cannot find location with id: '.$request->locationId);
                }

                $location->state = LocationState::OCCUPIED;
                $location->save();

                $expiryDate = date_add(new \DateTime(), date_interval_create_from_date_string($request->duration.' '.strtolower($request->duration_unit)));

                $subscription = Subscription::create([
                    'user_id' => auth('api')->user()->id,
                    'location_id' => $request->location_id,
                    'duration' => $request->duration,
                    'duration_unit' => $request->duration_unit,
                    'active' => false,
                    'expiry_date' => $expiryDate,
                ]);

                $subscription->location = $location;

                $message .= 'Successfully created transaction with id: ' . $subscription->id;
                return response()->json([
                    'message'=> $message,
                    'subscription' => $subscription
                ], 201);
            } catch (\Error $error) {
                $message .= 'Failed with error: ' . $error->getMessage();
                return response()->json(['message' => $message], 500);
            }
        }
    }
}
