<?php

namespace Database\Seeders;

use Illuminate\Database\Seeder;
use App\Models\Bill_driver;
use App\Models\Pin;

class BillDriverSeeder extends Seeder
{
    public function run(): void
    {
        Bill_driver::create([
            'id_driver' => 1,
            'id_bill_user' => 1,
            'state_bill' => 'accept',
        ]);

        Bill_driver::create([
            'id_driver' => 2,
            'id_bill_user' => 2,
            'state_bill' => 'accept',
        ]);

        Pin::create([
            'id_billDriver' => 1,
            'PIN' => '1234',
        ]);

        Pin::create([
            'id_billDriver' => 2,
            'PIN' => '5678',
        ]);
    }
}