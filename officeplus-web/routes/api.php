<?php

use App\Http\Controllers\AuthController;
use App\Http\Controllers\DeviceController;
use App\Http\Controllers\InvoiceController;
use App\Http\Controllers\LocationController;
use App\Http\Controllers\SubscriptionController;
use App\Http\Controllers\TransactionController;
use Illuminate\Support\Facades\Route;

/*
|--------------------------------------------------------------------------
| API Routes
|--------------------------------------------------------------------------
|
| Here is where you can register API routes for your application. These
| routes are loaded by the RouteServiceProvider and all of them will
| be assigned to the "api" middleware group. Make something great!
|
*/

Route::group([
    'middleware' => 'api',
    'prefix' => 'auth'
], function () {
    Route::controller(AuthController::class)->group(function () {
        Route::post('/login', 'login');
        Route::post('/register', 'register');
        Route::post('/verify/{id}', 'verify');
        Route::middleware('jwt.auth')->get('/profile', 'userProfile');
        Route::middleware('jwt.auth')->post('/logout', 'logout');
        Route::middleware('jwt.auth')->post('/refresh', 'refresh');
    });
});

Route::group([
    'middleware' => 'api',
    'prefix' => 'subscriptions'
], function () {
    Route::controller(SubscriptionController::class)->group(function () {
        Route::middleware('jwt.auth')->get('/', 'listByUser');
        Route::middleware('jwt.auth')->post('/','store');
    });
});

Route::group([
    'middleware' => 'api',
    'prefix'=> 'transactions'
], function () {
    Route::controller(TransactionController::class)->group(function () {
        Route::middleware('jwt.auth')->post('/','store');
        Route::middleware('jwt.auth')->get('/ipaymu-config', 'ipaymuConfig');
    });
});

Route::group([
    'middleware' => 'api',
    'prefix'=> 'locations'
], function () {
    Route::controller(LocationController::class)->group(function () {
        Route::middleware('jwt.auth')->get('/{id}', 'findById');
        Route::middleware('jwt.auth')->patch('/{id}/maintenance', 'updateMaintenance');
    });
});

Route::group([
    'middleware' => 'api',
    'prefix'=> 'invoices'
], function () {
    Route::controller(InvoiceController::class)->group(function () {
        Route::middleware('jwt.auth')->get('/', 'listByUser');
    });
});

Route::group([
    'middleware' => 'api',
    'prefix'=> 'devices'
], function () {
    Route::controller(DeviceController::class)->group(function () {
        Route::get('/{code}', 'findByCode');
        Route::middleware('jwt.auth')->get('/{deviceId}/toggle-state', 'toggleState');
    });
});
