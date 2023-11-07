<?php

namespace App\Http\Controllers;

use App\Models\Device;
use App\Models\Location;
use App\Models\Message;
use App\Models\MessageType;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Validator;

class DeviceController extends Controller
{
    public function list(array $extras = []) {
        $devices = Device::paginate(10);
        return view('pages.device', array_merge(['devices' => $devices], $extras));
    }

    public function findByCode(Request $request, String $code) {
        $device = Device::where('code', $code)->first();

        if (!$device) {
            return response()->json(['message'=> 'Could not find device with code '. $code ],404);
        }

        return response()->json($device);
    }

    public function index() {
        $locations = Location::where('active', true)->get();
        return $this->list(['locations' => $locations]);
    }

    public function store(Request $request) {
        $messages = array();

        $validator = Validator::make($request->all(), [
            'code' => ['required', 'unique:devices', 'string'],
            'type' => ['required', 'in:LIGHT,LOCK'],
            'locationId' => ['required', 'string']
        ]);

        if ($validator->fails()) {
            foreach ($validator->errors()->all() as $error) {
                array_push($messages, new Message($error, MessageType::ERROR));
            }
        } else {
            try {
                $device = Device::create([
                    'code' => $request->code,
                    'type' => $request->type,
                    'location_id' => $request->locationId
                ]);

                array_push($messages, new Message('Device created successfully with the ID: '.$device->id, MessageType::SUCCESS));
            } catch (\Error $error) {
                array_push($messages, new Message('Failed with error: '.$error->getMessage(), MessageType::ERROR));
            }
        }

        $locations = Location::where('active', true)->get();
        return $this->list(['messages' => $messages, 'locations' => $locations]);
    }

    public function destroy(Request $request, string $deviceId) {
        $messages = array();

        try {
            $device = Device::find($deviceId);

            if (!$device) {
                throw new \Error('Device with id '.$deviceId.' not found!');
            }

            // Delete Invoice
            $device->delete();
        } catch (\Error $error) {
            array_push($messages, new Message($error->getMessage(),  MessageType::ERROR));
        }

        $urlComponents =  explode('?', $request->session()->previousUrl());
        $url = '/devices';

        if (count($urlComponents) > 1 && $urlComponents[1]) {
            $url .= '?'.$urlComponents[1];
        }

        return redirect($url)->with('messages', $messages);
    }

    public function toggleState(Request $request, string $deviceId) {
        $device = Device::find($deviceId);

        if (!$device) {
            return response()->json([
                'message' => 'Failed to find device'
            ], 404);
        }

        $device->status = !$device->status;
        $device->save();

        $message = $device->status? 'Device turned on': 'Device turned off';

        return response()->json([
            'message'=> $message
        ], 200);
    }

    public function toggleActivation(Request $request, string $deviceId) {
        $messages = array();

        $device = Device::find($deviceId);

        if (!$device) {
            array_push($messages, new Message('Device with id '.$deviceId.' not found in database', MessageType::ERROR));
        } else {
            try {
                $device->active = !$device->active;
                $messageState = $device->active ? 'Activated': 'Deactivated';

                $device->save();

                array_push($messages, new Message($messageState.' device with id '.$deviceId, MessageType::SUCCESS));
            } catch (\Error $error) {
                array_push($messages, new Message('Failed with error: '.$error->getMessage(), MessageType::ERROR));
            }
        }

        $urlComponents =  explode('?', $request->session()->previousUrl());
        $url = '/devices';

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
        }

        $devices = Device::where('code', 'like', '%'.$keyword.'%')->paginate(10);

        if (!$devices) {
            array_push($messages, new Message('No search results found!', MessageType::ERROR));
            return redirect('/devices')->with('messages', $messages);
        }

        $locations = Location::where('active', true)->get();
        return view('pages.device', ['devices'=> $devices, 'locations' => $locations, 'messages'=> $messages]);
    }
}
