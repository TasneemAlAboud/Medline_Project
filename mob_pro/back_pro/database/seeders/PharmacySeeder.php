<?php

namespace Database\Seeders;

use Illuminate\Database\Seeder;
use App\Models\Pharmacy;
use Illuminate\Support\Facades\Hash;

class PharmacySeeder extends Seeder
{
    public function run(): void
    {
        Pharmacy::create([
            'PhName' => 'Central Pharmacy',
            'PhPhone' => '0912345678',
            'email' => 'pharma@example.com',
            'password' => Hash::make('pharma123'),
            'license' => 'LIC001',
            'certificate' => 'CERT001',
            'state' => 'accept',
            'state2' => 'NotYetDetermined',
            'state3' => 'accept',
            'image' => 'public/uploads/pharmacy1.jpg',
        ]);

        Pharmacy::create([
            'PhName' => 'City Pharmacy',
            'PhPhone' => '0987654321',
            'email' => 'citypharma@example.com',
            'password' => Hash::make('pharma123'),
            'license' => 'LIC002',
            'certificate' => 'CERT002',
            'state' => 'accept',
            'state2' => 'NotYetDetermined',
            'state3' => 'accept',
            'image' => 'public/uploads/pharmacy2.jpg',
        ]);

        Pharmacy::create([
            'PhName' => 'Green Pharmacy',
            'PhPhone' => '0923456789',
            'email' => 'green@example.com',
            'password' => Hash::make('pharma123'),
            'license' => 'LIC003',
            'certificate' => 'CERT003',
            'state' => 'accept',
            'state2' => 'NotYetDetermined',
            'state3' => 'accept',
            'image' => 'public/uploads/pharmacy3.jpg',
        ]);

        Pharmacy::create([
            'PhName' => 'Blue Pharmacy',
            'PhPhone' => '0934567890',
            'email' => 'blue@example.com',
            'password' => Hash::make('pharma123'),
            'license' => 'LIC004',
            'certificate' => 'CERT004',
            'state' => 'accept',
            'state2' => 'NotYetDetermined',
            'state3' => 'accept',
            'image' => 'public/uploads/pharmacy4.jpg',
        ]);

        Pharmacy::create([
            'PhName' => 'Health Pharmacy',
            'PhPhone' => '0945678901',
            'email' => 'health@example.com',
            'password' => Hash::make('pharma123'),
            'license' => 'LIC005',
            'certificate' => 'CERT005',
            'state' => 'accept',
            'state2' => 'NotYetDetermined',
            'state3' => 'accept',
            'image' => 'public/uploads/pharmacy5.jpg',
        ]);
    }
}