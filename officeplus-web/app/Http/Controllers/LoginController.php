<?php

namespace App\Http\Controllers;

use App\Models\Message;
use App\Models\MessageType;
use Illuminate\Http\Request;
use Illuminate\Http\RedirectResponse;
use Illuminate\Support\Facades\Auth;
use App\Models\User;
use App\Models\UserType;

class LoginController extends Controller
{
    public function index() {
        if (!Auth::check()) {
            return view('auth.login');
        }

        return redirect()->intended('/');
    }

    public function authenticate(Request $request): RedirectResponse
    {
        $user = User::wherePhone($request->input('phone'))->first();

        if ($user && $user->type == UserType::ADMIN && $user->active) {
            $credentials = $request->validate([
                'phone' => ['required', 'string', 'min:10'],
                'password' => ['required'],
            ]);

            if (Auth::attempt($credentials)) {
                $request->session()->regenerate();
                return redirect()->intended('/');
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
            ->withSuccess('You have logged out successfully!');;
    }
}
