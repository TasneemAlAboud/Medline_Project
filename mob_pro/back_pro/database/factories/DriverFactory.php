<?php

namespace Database\Factories;

use Illuminate\Database\Eloquent\Factories\Factory;
use Illuminate\Support\Facades\Hash;

class DriverFactory extends Factory
{
    protected static ?string $password;

    public function definition(): array
    {
        return [
            'DrName' => fake()->name(),
            'email' => fake()->unique()->safeEmail(),
            'DrPhone' => '09' . fake()->numerify('########'),
            'password' => static::$password ??= Hash::make('password'),
            'cv' => 'CV' . fake()->numerify('###'),
            'transport' => fake()->randomElement(['Motorcycle', 'Car', 'Van']),
            'state' => fake()->randomElement(['accept', 'NotYetDetermined']),
            'role' => 4,
        ];
    }
}