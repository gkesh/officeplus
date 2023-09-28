<?php

namespace App\Traits;

trait Enumifier {
    public static function enumify(String $string): self {
        return constant("self::$string")->value;
    }
}
