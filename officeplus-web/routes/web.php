<?php

use App\Http\Controllers\InvoiceController;
use App\Http\Controllers\LocationController;
use App\Http\Controllers\LoginController;
use App\Http\Controllers\UserController;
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

Route::prefix('invoices')->group(function () {
    Route::controller(InvoiceController::class)->group(function () {
        Route::get('/', 'index')->middleware('auth:web');
        Route::post('/', 'store')->middleware('auth:web');
    });
});

Route::prefix('locations')->group(function () {
    Route::controller(LocationController::class)->group(function () {
        Route::get('/', 'index')->middleware('auth:web');
        Route::post('/', 'store')->middleware('auth:web');
    });
});

Route::prefix('users')->group(function () {
    Route::controller(UserController::class)->group(function () {
        Route::get('/', 'index')->middleware('auth:web');
    });
});

Route::controller(LoginController::class)->group(function () {
    Route::get('/login', 'index')->name('login');
    Route::get('/logout', 'logout')->name('logout');
    Route::post('/login', 'authenticate')->name('authenticate');
});
