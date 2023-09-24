<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

enum DurationUnit: string {
    case HOUR = 'hour';
    case DAY = 'day';
}

class Subscription extends Model
{
    use HasFactory;

    protected $fillable = [
        'location_id',
        'user_id',
        'duration',
        'duration_unit',
        'active'
    ];

    protected $casts = [
        'active' => 'boolean',
        'duration' => DurationUnit::class
    ];
}
