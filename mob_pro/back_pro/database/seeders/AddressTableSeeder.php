<?php

namespace Database\Seeders;

use Illuminate\Database\Seeder;
use App\Models\Address;

class AddressTableSeeder extends Seeder
{
    public function run(): void
    {
        Address::create([
            'id_bill_user' => 1,
            'Governorate_name' => 'Damascus',
            'Area_name' => 'Al-Mazraa',
            'street_name' => 'Delivery Street 1',
        ]);

        Address::create([
            'id_bill_user' => 2,
            'Governorate_name' => 'Aleppo',
            'Area_name' => 'Al-Sabil',
            'street_name' => 'Delivery Street 2',
        ]);
    }
}