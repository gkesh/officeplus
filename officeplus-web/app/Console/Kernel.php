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
        // Clearing locations from inactive subscriptions
        $schedule->call(function () {
            $oneHourAgo = now()->subHour();

            DB::table('subscriptions')
                ->where('expiry_date', '<', $oneHourAgo)
                ->update(['active' => 0]);

            DB::table('locations')
                ->join('subscriptions', 'locations.id', '=', 'subscriptions.location_id')
                ->join('transactions', 'subscriptions.id', '=', 'transactions.subscription_id')
                ->where([
                    ['locations.state','<>', 'AVAILABLE'],
                    ['subscriptions.active', '=', 0],
                    ['transactions.state', '<>', 'PENDING']
                ])
                ->update(['locations.state' => 'AVAILABLE']);
        })->everyMinute();

        // Clearing OTP and unverified users
        $schedule->call(function () {
            $oneHourAgo = now()->subHour();

            DB::table('users')
                ->whereNull('phone_verified_at')
                ->where([
                    ['type', '<>', 'ADMIN'],
                    ['created_at', '<', $oneHourAgo]
                ])
                ->delete();

            DB::table('registration_otp')
                ->where('expires_at', '<', now())
                ->delete();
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
