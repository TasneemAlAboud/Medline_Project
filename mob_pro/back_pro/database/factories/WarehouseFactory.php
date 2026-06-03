<?php

namespace Database\Factories;

use Illuminate\Database\Eloquent\Factories\Factory;
use Illuminate\Support\Facades\Hash;

class WarehouseFactory extends Factory
{
    protected static ?string $password;

    public function definition(): array
    {
        return [
            'WaName' => fake()->company() . ' Warehouse',
            'WaPhone' => '09' . fake()->numerify('########'),
            'email' => fake()->unique()->safeEmail(),
            'password' => static::$password ??= Hash::make('password'),
            'license' => 'WLIC' . fake()->numerify('###'),
            'state' => fake()->randomElement(['accept', 'NotYetDetermined']),
            'state2' => 'NotYetDetermined',
            'state3' => 'NotYetDetermined',
            'role' => 2,
        ];
    }
}