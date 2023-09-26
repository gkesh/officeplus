<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;

class LocationController extends Controller
{
    // Show locations
    public function index() {
        return view('pages.location');
    }

    // Create location
    public function store(Request $request) {
        var_dump($request);
    }
}
