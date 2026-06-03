<?php

namespace Database\Seeders;

use Illuminate\Database\Seeder;
use App\Models\Pay;
use App\Models\PayPH;
use App\Models\PayWA;

class PaySeeder extends Seeder
{
    public function run(): void
    {
        Pay::create([
            'value_pay' => 1000000,
        ]);

        PayPH::create([
            'id_pharma' => 1,
            'image' => 'public/uploads/payph1.jpg',
        ]);

        PayWA::create([
            'id_warehouse' => 1,
            'image' => 'public/uploads/paywa1.jpg',
        ]);
    }
}