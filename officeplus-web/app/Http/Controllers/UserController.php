<?php

namespace App\Http\Controllers;

use App\Models\User;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;


class UserController extends Controller
{
    public function list(array $extras = []) {
        $currentUserId = Auth::user()->id;
        $users = User::where('id', '!=', $currentUserId)->paginate(10);

        return view('pages.user', array_merge(['users' => $users], $extras));
    }

    public function index() {
        return $this->list();
    }

    public function edit(Request $request, string $userId) {
        $user = User::find($userId);

        if (!$user) {
            return redirect('/users');
        }

        return $this->list(['selectedUser' => $user]);
    }

    public function update(Request $request) {
        //
    }
}
