<?php

use App\Http\Controllers\InvoiceController;
use App\Http\Controllers\LocationController;
use App\Http\Controllers\LoginController;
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
})->middleware('auth:web');

Route::controller(InvoiceController::class)->group(function () {
    Route::get('/invoices', 'index')->middleware('auth:web');
    Route::post('/invoices', 'store')->middleware('auth:web');
});

Route::controller(LocationController::class)->group(function () {
    Route::get('/locations', 'index')->middleware('auth:web');
    Route::post('/locations', 'store')->middleware('auth:web');
});

Route::get('/users', function () {
    return view('pages.user');
})->middleware('auth:web');

Route::controller(LoginController::class)->group(function () {
    Route::get('/login', 'index')->name('login');
    Route::get('/logout', 'logout')->name('logout');
    Route::post('/login', 'authenticate')->name('authenticate');

});
