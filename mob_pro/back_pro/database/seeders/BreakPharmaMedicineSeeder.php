<?php

namespace Database\Seeders;

use Illuminate\Database\Seeder;
use App\Models\Break_pharma_medicine;

class BreakPharmaMedicineSeeder extends Seeder
{
    public function run(): void
    {
        Break_pharma_medicine::create(['id_pharma' => 1, 'id_ph_medicine' => 1]);
        Break_pharma_medicine::create(['id_pharma' => 1, 'id_ph_medicine' => 2]);
        Break_pharma_medicine::create(['id_pharma' => 2, 'id_ph_medicine' => 1]);
        Break_pharma_medicine::create(['id_pharma' => 2, 'id_ph_medicine' => 3]);
    }
}