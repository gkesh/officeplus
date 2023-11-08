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

            DB::table('locations')
                ->join('subscriptions', 'locations.id', '=', 'subscriptions.location_id')
                ->where('location.state','<>', 'AVAILABLE')
                ->where('subscriptions.expiry_date', '<', $oneHourAgo)
                ->update(['location.state' => 'AVAILABLE']);
        })->everyMinute();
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
