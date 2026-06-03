<?php

namespace Database\Seeders;

use Illuminate\Database\Seeder;
use App\Models\AddressUser;
use App\Models\AddressPharma;
use App\Models\AddressWarehouse;
use App\Models\AddressDriver;

class AddressSeeder extends Seeder
{
    public function run(): void
    {
        AddressUser::create([
            'id_user' => 1,
            'Governorate_name' => 'Damascus',
            'Area_name' => 'Al-Mazraa',
            'street_name' => 'Street 123',
        ]);

        AddressUser::create([
            'id_user' => 2,
            'Governorate_name' => 'Aleppo',
            'Area_name' => 'Al-Sabil',
            'street_name' => 'Street 456',
        ]);

        AddressPharma::create([
            'id_pharma' => 1,
            'Governorate_name' => 'Damascus',
            'Area_name' => 'Al-Hamra',
            'street_name' => 'Pharmacy Street',
        ]);

        AddressPharma::create([
            'id_pharma' => 2,
            'Governorate_name' => 'Aleppo',
            'Area_name' => 'Al-Rashidin',
            'street_name' => 'Medical Street',
        ]);

        AddressWarehouse::create([
            'id_warehouse' => 1,
            'Governorate_name' => 'Damascus',
            'Area_name' => 'Industrial Area',
            'street_name' => 'Warehouse District',
        ]);

        AddressDriver::create([
            'id_driver' => 1,
            'Governorate_name' => 'Damascus',
            'Area_name' => 'Al-Mazraa',
            'street_name' => 'Driver Street',
        ]);
    }
}