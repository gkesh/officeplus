<?php

namespace Database\Seeders;

// use Illuminate\Database\Console\Seeds\WithoutModelEvents;
use Illuminate\Database\Seeder;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Str;

class LocationSeeder extends Seeder
{
    /**
     * Run the database seeds.
     */
    public function run(): void
    {
        $locations = array();
        $location_types = ['DESK', 'ROOM', 'STORAGE'];

        for ($i = 0; $i < 100; $i++) {
            $location_type = $location_types[mt_rand(0, 2)];
            $location_title = mt_rand(11111, 99999);

            array_push($locations, [
                'title' => $location_type.'-'.$location_title,
                'description' => Str::random(50),
                'address' => Str::random(10).$location_title.' , Help Street, Atlantis, 44600',
                'latitude' => floatval('1.'.$location_title),
                'longitude' => floatval('-1.'.$location_title),
                'type' => $location_type,
                'image' => 'location_placeholder.png',
                'state' => 'AVAILABLE',
                'rate_hourly' => $location_type == 'DESK' ? 10000: null,
                'rate_daily' => 200000
            ]);
        }

        DB::table('locations')->insert($locations);
    }
}
