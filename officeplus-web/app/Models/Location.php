<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

enum LocationType: string {
    case DESK = 'DESK';
    case ROOM = 'ROOM';
    case STORAGE = 'STORAGE';
}

enum State: string {
    case AVAILABLE = 'AVAILABLE';
    case OCCUPIED = 'OCCUPIED';
    case MAINTENANCE = 'MAINTENANCE';
}

class Location extends Model
{
    use HasFactory;

    protected $fillable = [
        'title',
        'description',
        'address',
        'latitude',
        'longitude',
        'type',
        'active',
        'image',
        'state',
        'rate_hourly',
        'rate_daily'
    ];

    protected $casts = [
        'active' => 'boolean',
        'type' => LocationType::class,
        'state' => State::class
    ];
}
