<?php

namespace App\Interfaces;

use App\Models\Badge;

interface Badged {
    public function badge (): Badge;
}

