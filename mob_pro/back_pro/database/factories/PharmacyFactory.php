<?php

namespace Database\Factories;

use Illuminate\Database\Eloquent\Factories\Factory;
use Illuminate\Support\Facades\Hash;

class PharmacyFactory extends Factory
{
    protected static ?string $password;

    public function definition(): array
    {
        return [
            'PhName' => 'Test Pharmacy',
            'PhPhone' => '0912345678',
            'email' => 'testpharma@example.com',
            'password' => static::$password ??= Hash::make('password'),
            'license' => 'LIC001',
            'certificate' => 'CERT001',
            'state' => 'accept',
            'state2' => 'NotYetDetermined',
            'state3' => 'accept',
        ];
    }
}