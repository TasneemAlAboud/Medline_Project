<?php

namespace Database\Seeders;

use Illuminate\Database\Seeder;
use App\Models\ValuationDr;
use App\Models\ValuationPh;

class ValuationSeeder extends Seeder
{
    public function run(): void
    {
        ValuationDr::create([
            'id_driver' => 1,
            'id_star' => 5,
            'id_user' => 1,
        ]);

        ValuationDr::create([
            'id_driver' => 2,
            'id_star' => 4,
            'id_user' => 1,
        ]);

        ValuationPh::create([
            'id_pharma' => 1,
            'id_star' => 5,
            'id_user' => 1,
        ]);

        ValuationPh::create([
            'id_pharma' => 2,
            'id_star' => 4,
            'id_user' => 2,
        ]);
    }
}