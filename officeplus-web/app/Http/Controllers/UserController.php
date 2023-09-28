<?php

namespace App\Http\Controllers;

use App\Models\User;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;


class UserController extends Controller
{
    public function index() {
        $currentUserId = Auth::user()->id;
        $users = User::where('id', '!=', $currentUserId)->paginate(10);

        return view('pages.user', ['users' => $users]);
    }
}
