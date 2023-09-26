<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

enum Mode: string {
    case IPAYMU = 'IPAYMU';
    case CREDIT = 'CREDIT';
    case DEBIT = 'DEBIT';
    case EMPLOYEE_CREDIT = 'EMPLOYEE_CREDIT';
}

class Transaction extends Model
{
    use HasFactory;

    protected $fillable = [
        'subscription_id',
        'complete',
        'transaction_code',
        'amount',
        'mode'
    ];

    protected $casts = [
        'complete' => 'boolean',
        'mode' => Mode::class
    ];
}
