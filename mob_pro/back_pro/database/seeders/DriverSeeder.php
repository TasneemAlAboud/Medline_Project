<?php

namespace Database\Seeders;

use Illuminate\Database\Seeder;
use App\Models\Driver;
use Illuminate\Support\Facades\Hash;

class DriverSeeder extends Seeder
{
    public function run(): void
    {
        Driver::create([
            'DrName' => 'Ahmed Driver',
            'email' => 'driver@example.com',
            'DrPhone' => '0911223344',
            'password' => Hash::make('driver123'),
            'cv' => 'CV001',
            'transport' => 'Motorcycle',
            'state' => 'accept',
            'image' => 'public/uploads/driver1.jpg',
        ]);

        Driver::create([
            'DrName' => 'Sami Driver',
            'email' => 'sami@example.com',
            'DrPhone' => '0955667788',
            'password' => Hash::make('driver123'),
            'cv' => 'CV002',
            'transport' => 'Car',
            'state' => 'accept',
            'image' => 'public/uploads/driver2.jpg',
        ]);

        Driver::create([
            'DrName' => 'Omar Driver',
            'email' => 'omar@example.com',
            'DrPhone' => '0966778899',
            'password' => Hash::make('driver123'),
            'cv' => 'CV003',
            'transport' => 'Van',
            'state' => 'accept',
            'image' => 'public/uploads/driver3.jpg',
        ]);
    }
}