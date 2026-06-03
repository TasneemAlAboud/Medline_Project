<?php

namespace Database\Seeders;

use Illuminate\Database\Seeder;
use App\Models\PricBill;

class PricBillSeeder extends Seeder
{
    public function run(): void
    {
        PricBill::create([
            'price' => 5000,
            'id_bill_pharma' => 1,
        ]);
    }
}