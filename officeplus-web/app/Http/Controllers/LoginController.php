<?php

namespace App\Http\Controllers;

use App\Models\Message;
use App\Models\MessageType;
use Illuminate\Http\Request;
use Illuminate\Http\RedirectResponse;
use Illuminate\Support\Facades\Auth;
use App\Models\User;
use App\Models\UserType;
use Illuminate\Support\Facades\Validator;

class LoginController extends Controller
{
    public function index() {
        if (!Auth::check()) {
            return view('auth.login');
        }

        return redirect()->intended('/');
    }

    public function register() {
        if (!Auth::check()) {
            return view('auth.register');
        }

        return redirect()->intended('/');
    }

    public function store(Request $request) {
        $validator = Validator::make($request->all(), [
            'name' => 'required|string|between:2,100',
            'email' => 'string|email|max:100',
            'phone' => 'required|string|max:10',
            'password' => 'required|string|confirmed|min:8'
        ]);

        $messages = array();

        if (!$validator->fails()) {
            $user = User::create([
                'name' => $request->name,
                'type' => UserType::ADMIN,
                'email'=> $request->email,
                'phone' => $request->phone,
                'password' => bcrypt($request->password),
                'active' => false
            ]);

            array_push($messages, new Message('User created successfully with id: '.$user->id, MessageType::SUCCESS));
            return view('auth.login', ['messages' => $messages]);
        }

        foreach ($validator->errors()->all() as $error) {
            array_push($messages, new Message($error, MessageType::ERROR));
        }

        return view('auth.register', ['messages' => $messages]);
    }

    public function authenticate(Request $request): RedirectResponse
    {
        $user = User::wherePhone($request->input('phone'))->first();

        if ($user && $user->type == UserType::ADMIN && $user->active) {
            $validator = Validator::make($request->all(), [
                'phone' => ['required', 'string', 'min:10'],
                'password' => ['required'],
            ]);

            if (!$validator->fails()) {
                $credentials = $validator->validated();

                if (Auth::attempt($credentials)) {
                    $request->session()->regenerate();
                    return redirect()->intended('/');
                }
            }
        }

        $messages = [
            new Message('The provided credentials are invalid.', MessageType::ERROR)
        ];

        return back()->with([
            'messages' => $messages,
        ])->onlyInput('phone');
    }

    public function logout (Request $request) {
        Auth::logout();
        $request->session()->invalidate();
        $request->session()->regenerateToken();
        return redirect()->route('login')
            ->withSuccess('You have logged out successfully!');
    }
}
