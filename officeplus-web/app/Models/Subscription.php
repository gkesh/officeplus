<?php

namespace App\Models;

use App\Traits\Enumifier;
use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

enum DurationUnit: string {
    use Enumifier;

    case HOUR = 'HOUR';
    case DAY = 'DAY';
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
