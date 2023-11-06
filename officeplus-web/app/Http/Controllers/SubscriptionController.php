<?php

namespace App\Http\Controllers;
use App\Models\Subscription;

class SubscriptionController extends Controller
{
    public function listByUser() {
        $subscriptions = Subscription::with(['location' => ['devices']])->where("user_id", auth('api')->user()->id)->get();
        return response()->json($subscriptions);
    }
}
