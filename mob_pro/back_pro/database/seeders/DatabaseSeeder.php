<?php

namespace Database\Seeders;

use Illuminate\Database\Seeder;

class DatabaseSeeder extends Seeder
{
    public function run(): void
    {
        $this->call([
            UserSeeder::class,
            AdminSeeder::class,
            PharmacySeeder::class,
            DriverSeeder::class,
            WarehouseSeeder::class,
            PharmaMedicineSeeder::class,
            WarehouseMedicineSeeder::class,
            BreakPharmaMedicineSeeder::class,
            BreakWarehouseMedicineSeeder::class,
            AddressSeeder::class,
            StarSeeder::class,
            BillUserSeeder::class,
            AddressTableSeeder::class,
            BillDriverSeeder::class,
            BillPharmaSeeder::class,
            PricBillSeeder::class,
            UserRequestSeeder::class,
            FavoretSeeder::class,
            FavoretAdminSeeder::class,
            ValuationSeeder::class,
            ComplaintSeeder::class,
            PaySeeder::class,
            PublicRecordSeeder::class,
        ]);
    }
}
