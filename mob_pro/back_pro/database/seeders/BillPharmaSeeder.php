<?php

namespace Database\Seeders;

use Illuminate\Database\Seeder;
use App\Models\Bill_pharma;

class BillPharmaSeeder extends Seeder
{
    public function run(): void
    {
        Bill_pharma::create([
            'id_pharma' => 1,
            'state_bill' => 'accept',
        ]);

        Bill_pharma::create([
            'id_pharma' => 2,
            'state_bill' => 'NotYetDetermined',
        ]);
    }
}