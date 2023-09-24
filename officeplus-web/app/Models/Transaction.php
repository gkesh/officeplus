<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

enum Mode: string {
    case IPAYMU = 'ipaymu';
    case CREDIT = 'credit';
    case DEBIT = 'debit';
    case EMPLOYEE_CREDIT = 'employee_credit';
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
