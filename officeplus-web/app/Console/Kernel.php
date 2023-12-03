<?php

namespace App\Console;

use Illuminate\Console\Scheduling\Schedule;
use Illuminate\Foundation\Console\Kernel as ConsoleKernel;
use Illuminate\Support\Facades\DB;

class Kernel extends ConsoleKernel
{
    /**
     * Define the application's command schedule.
     */
    protected function schedule(Schedule $schedule): void
    {
        $schedule->call(function () {
            $oneHourAgo = now()->subHour();

            DB::table('subscriptions')
                ->where('expiry_date', '<', $oneHourAgo)
                ->update(['active' => 0]);
        })->everyMinute();

        $schedule->call(function () {
            DB::table('locations')
                ->join('subscriptions', 'locations.id', '=', 'subscriptions.location_id')
                ->where([
                    ['locations.state','<>', 'AVAILABLE'],
                    ['subscriptions.active', '=', 0]
                ])
                ->update(['locations.state' => 'AVAILABLE']);
        })->everyMinute();

        // $schedule->call(function () {
        //     $fiftenMinutesAgo = now()->subMinutes(15);

        //     DB::table('registration_otp')
        //         ->where('created_at', '<', $fiftenMinutesAgo)
        //         ->delete();
        // })->everyMinute();
    }

    /**
     * Register the commands for the application.
     */
    protected function commands(): void
    {
        $this->load(__DIR__.'/Commands');

        require base_path('routes/console.php');
    }
}
