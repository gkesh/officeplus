<?php

use Illuminate\Support\Facades\Route;

/*
|--------------------------------------------------------------------------
| Web Routes
|--------------------------------------------------------------------------
|
| Here is where you can register web routes for your application. These
| routes are loaded by the RouteServiceProvider and all of them will
| be assigned to the "web" middleware group. Make something great!
|
*/

Route::get('/', function () {
    return view('pages.home');
})->middleware('auth:web');

Route::get('/invoices', function () {
    return view('pages.invoice');
})->middleware('auth:web');;

Route::get('/locations', function () {
    return view('pages.location');
})->middleware('auth:web');;

Route::get('/users', function () {
    return view('pages.user');
})->middleware('auth:web');;

Route::get('/login', function () {
    return view('auth.login');
})->name('login');

Route::get('/register', function () {
    return view('auth.register');
});
