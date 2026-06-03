<?php

namespace Database\Seeders;

use Illuminate\Database\Seeder;
use App\Models\Break_warehouse_medicine;

class BreakWarehouseMedicineSeeder extends Seeder
{
    public function run(): void
    {
        Break_warehouse_medicine::create(['id_warehouse' => 1, 'id_medicine_wa' => 1]);
        Break_warehouse_medicine::create(['id_warehouse' => 1, 'id_medicine_wa' => 2]);
        Break_warehouse_medicine::create(['id_warehouse' => 2, 'id_medicine_wa' => 1]);
    }
}