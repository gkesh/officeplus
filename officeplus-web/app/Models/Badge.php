<?php

namespace App\Models;

class Badge {
    public function __construct(string $color, string $icon) {
        $this->color = $color;
        $this->icon = $icon;
    }
}
