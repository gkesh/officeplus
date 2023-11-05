<?php

namespace App\Models;

use App\Interfaces\Badged;
use App\Models\Location;
use App\Traits\Enumifier;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\HasOne;

enum DeviceType: string implements Badged {
    use Enumifier;

    case LOCK = 'LOCK';
    case LIGHT = 'LIGHT';

    public function badge(): Badge {
        return match($this) {
            DeviceType::LOCK => new Badge('red', 'lock'),
            DeviceType::LIGHT => new Badge('amber', 'lightbulb')
        };
    }

    public function text(): string {
        return match($this) {
            DeviceType::Light => 'Light',
            DeviceType::LOCK => 'Lock'
        };
    }
}

class Device extends Model
{
    use HasFactory;

    protected $fillable = [
        "location_id",
        "code",
        "type",
        "status",
        "active"
    ];

    protected $casts = [
        "active"=> "boolean",
        "status" => "boolean",
        "type" => DeviceType::class
    ];

    public function location(): HasOne {
        return $this->hasOne(Location::class, "id", "location_id");
    }
}
