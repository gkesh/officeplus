<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use Illuminate\Http\RedirectResponse;
use Illuminate\Support\Facades\Auth;
use App\Models\User;
use App\Models\UserType;

class LoginController extends Controller
{
    public function authenticate(Request $request): RedirectResponse
    {
        $user = User::wherePhone($request->input('phone'))->first();

        if ($user->type == UserType::ADMIN && $user->active) {
            $credentials = $request->validate([
                'phone' => ['required', 'tel'],
                'password' => ['required'],
            ]);

            if (Auth::attempt($credentials)) {
                $request->session()->regenerate();
                return redirect()->intended('/');
            }
        }

        return back()->withErrors([
            'phone' => 'The provided credentials are invalid.',
        ])->onlyInput('phone');
    }
}
