<?php

namespace Database\Factories;

use Illuminate\Database\Eloquent\Factories\Factory;
use Illuminate\Support\Str;
use Illuminate\Support\Facades\Hash;

/**
 * @extends \Illuminate\Database\Eloquent\Factories\Factory<\App\Models\User>
 */
class UserFactory extends Factory
{
    /**
     * Define the model's default state.
     *
     * @return array<string, mixed>
     */
    public function definition(): array
    {
        return [
            'name' => fake()->name(),
            'email' => fake()->unique()->safeEmail(),
            'phone' => strval(mt_rand(9800000000, 9899999999)),
            'phone_verified_at' => fake()->dateTime(),
            'password' => Hash::make('password'),
            'remember_token' => Str::random(10),
            'type' => ['ADMIN', 'STAFF', 'MEMBER'][mt_rand(0, 2)],
            'profile' => 'profile_placeholder.png',
            'active' => (bool) rand(0, 1)
        ];
    }

    /**
     * Indicate that the model's email address should be unverified.
     */
    public function unverified(): static
    {
        return $this->state(fn (array $attributes) => [
            'phone_verified_at' => null,
        ]);
    }
}
