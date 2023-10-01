<?php

namespace App\Http\Controllers;

use App\Models\Location;
use App\Models\Message;
use App\Models\MessageType;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Validator;

class LocationController extends Controller
{
    public function list(array $extras = []) {
        $locations = Location::orderBy('created_at', 'desc')->paginate(10);
        return view('pages.location', array_merge(['locations' => $locations], $extras));
    }

    // Show locations
    public function index() {
        return $this->list();
    }

    // Create location
    public function store(Request $request) {
        $messages = array();

        $validator = Validator::make($request->all(), [
            'title' => ['required', 'string'],
            'type' => ['required', 'in:DESK,STORAGE,ROOM'],
            'address' => ['required', 'string'],
            'image' => ['required', 'mimes:png,jpg,jpeg', 'max:5120', 'min:1']
        ]);

        if ($validator->fails()) {
            foreach ($validator->errors() as $error) {
                array_push($messages, new Message($error, MessageType::ERROR));
            }
        }

        try {
            if (!$request->rate_hourly && !$request->rate_daily) {
                throw new \Error("All rates cannot be empty");
            }

            $image = $request->type.time().'.'.$request->image->extension();

            $location = Location::create([
                'title' => $request->title,
                'type' => $request->type,
                'description' => $request->description,
                'address' => $request->address,
                'latitude' => floatval($request->latitude),
                'longitude' =>floatval($request->longitude),
                'rate_hourly' => $request->rate_hourly,
                'rate_daily' => $request->rate_daily,
                'image' => $image
            ]);

            $request->image->storeAs('images/products', $image);

            array_push($messages, new Message('Location created successfully with the ID: '.$location->id, MessageType::SUCCESS));
        } catch (\Error $error) {
            array_push($messages, new Message('Failed with error: '.$error->getMessage(), MessageType::ERROR));
        }

        return $this->list(['messages' => $messages]);
    }

    public function edit(Request $request, string $locationId) {
        $location = Location::find($locationId);

        if (!$location) {
            return redirect('/locations');
        }

        return $this->list(['selectedLocation' => $location]);
    }

    public function update(Request $request) {
        //
    }
}
