<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;
use Twilio\Rest\Client;
use App\Models\User;
use App\Models\UserType;
use Validator;

class AuthController extends Controller
{
    public function __construct() {
        $this->middleware('auth:api', ['except' => ['login', 'register', 'verify', 'resendOtp']]);
    }

    public function login(Request $request) {
        $loginValidator = Validator::make($request -> all(), [
            'phone' => 'required',
            'password' => 'required|string|min:6',
        ]);

        if ($loginValidator->fails()) {
            return response()->json($loginValidator->errors(), 422);
        }

        $user = User::wherePhone($request->input('phone'))->first();

        if ($user->type == UserType::ADMIN || !$user->active) {
            return response()->json(['error' => 'Invalid user type, please user member account.'], 401);
        }

        if (! $token = auth()->guard('api')->attempt($loginValidator->validated())) {
            return response()->json(['error' => 'Unauthorized'], 401);
        }

        return $this->createNewToken($token);
    }

    private function sendMessage($message, $recipients) {
        $account_sid = getenv("TWILIO_SID");
        $auth_token = getenv("TWILIO_AUTH_TOKEN");
        $twilio_number = getenv("TWILIO_NUMBER");
        $client = new Client($account_sid, $auth_token);
        $client->messages->create($recipients, ['from' => $twilio_number, 'body' => $message]);
    }

    private function generateOtp($userId) {
        $otp = strval(mt_rand(10000000, 99999999));
        $expiresAt = date_add(new \DateTime(), date_interval_create_from_date_string('15 minutes'));

        // Create OTP for verification
        DB::table('registration_otp')->insert([
            'user_id' => $userId,
            'code' => $otp,
            'expires_at' => $expiresAt,
        ]);

        return $otp;
    }

    public function resendOtp(Request $request, String $userId) {
        try {
            $user = User::find($userId);

            if (!$user) {
                return response()->json(['error' => 'User not found, please retry signup!'], 404);
            }

            DB::table('registration_otp')->where([
                ['user_id', '=', $userId]
            ])->delete();

            // Call mobile API to send OTP here
            $otp = $this->generateOtp($user->id);
            $this->sendMessage('Here is your new OTP for your officeplus account activation :'.$otp, $user->phone);
            return response()->json(['message' => 'New OTP generated and sent', 'success' => true], 500);
        } catch (\Error $error) {
            $message .= 'Failed to resend OTP ' . $error->getMessage();
            return response()->json(['message' => $message], 500);
        }
    }

    public function register(Request $request) {
        try {
            $validator = Validator::make($request->all(), [
                'name' => 'required|string|between:2,100',
                'email' => 'string|email|max:100',
                'phone' => 'required|string|max:10',
                'password' => 'required|string|min:8',
                'type' => 'required|in:MEMBER,STAFF',
            ]);

            if($validator->fails()) {
                return response()->json($validator->errors()->toJson(), 400);
            }

            $user = User::create([
                'name' => $request->name,
                'type' => $request->type,
                'email'=> $request->email,
                'phone' => $request->phone,
                'password' => bcrypt($request->password),
                'active' => true,
                'profile' => 'profile_placeholder.png'
            ]);

            // Call mobile API to send OTP here
            $otp = $this->generateOtp($user->id);
            $this->sendMessage('Please use the following OTP for your officeplus account activation :'.$otp, getenv('TWILIO_COUNTRY_CODE').$request->phone);

            return response()->json([
                'message' => 'User successfully registered',
                'user' => $user
            ], 201);
        } catch (\Error $error) {
            $message .= 'Failed to register user: ' . $error->getMessage();
            return response()->json(['message' => $message], 500);
        }
    }

    public function verify(Request $request, String $userId) {
        try {
            $user = User::find($userId);

            if (!$user) {
                return response()->json(['error' => 'User not found'], 404);
            }

            $validator = Validator::make($request->all(), [
                'otp' => 'required|string|min:6',
            ]);

            if ($validator->fails()) {
                return response()->json($validator->errors()->toJson(), 400);
            }

            if (DB::table('registration_otp')->where([
                ['user_id', '=', $userId],
                ['code', '=', $request->otp]
            ])->exists()) {
                $user->active = true;
                $user->save();

                return response()->json(['verified' => true], 200);
            }

            return response()->json(['verified' => false], 200);
        } catch (\Error $error) {
            $message .= 'Failed to verify user: ' . $error->getMessage();
            return response()->json(['message' => $message], 500);
        }
    }

    public function logout() {
        auth()->guard('api')->logout();
        return response()->json(['message' => 'User successfully signed out']);
    }

    public function refresh() {
        return $this->createNewToken(auth()->guard('api')->refresh());
    }

    public function userProfile() {
        return response()->json(auth('api')->user());
    }

    protected function createNewToken($token){
        return response()->json([
            'access_token' => $token,
            'token_type' => 'bearer',
            'expires_in' => auth('api')->factory()->getTTL() * 60 * 24,
            'user' => auth('api')->user()
        ]);
    }
}
