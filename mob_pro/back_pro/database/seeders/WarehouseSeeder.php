<?php

namespace Database\Seeders;

use Illuminate\Database\Seeder;
use App\Models\Warehouse;
use Illuminate\Support\Facades\Hash;

class WarehouseSeeder extends Seeder
{
    public function run(): void
    {
        Warehouse::create([
            'WaName' => 'Central Warehouse',
            'WaPhone' => '0922334455',
            'email' => 'warehouse@example.com',
            'password' => Hash::make('warehouse123'),
            'license' => 'WLIC001',
            'state' => 'accept',
            'state2' => 'NotYetDetermined',
            'state3' => 'accept',
            'image' => 'public/uploads/warehouse1.jpg',
        ]);

        Warehouse::create([
            'WaName' => 'City Warehouse',
            'WaPhone' => '0933445566',
            'email' => 'citywarehouse@example.com',
            'password' => Hash::make('warehouse123'),
            'license' => 'WLIC002',
            'state' => 'accept',
            'state2' => 'NotYetDetermined',
            'state3' => 'accept',
            'image' => 'public/uploads/warehouse2.jpg',
        ]);

        Warehouse::create([
            'WaName' => 'North Warehouse',
            'WaPhone' => '0944556677',
            'email' => 'northwarehouse@example.com',
            'password' => Hash::make('warehouse123'),
            'license' => 'WLIC003',
            'state' => 'accept',
            'state2' => 'NotYetDetermined',
            'state3' => 'accept',
            'image' => 'public/uploads/warehouse3.jpg',
        ]);
    }
}