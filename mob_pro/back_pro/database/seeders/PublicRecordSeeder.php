<?php

namespace Database\Seeders;

use Illuminate\Database\Seeder;
use App\Models\Public_record;

class PublicRecordSeeder extends Seeder
{
    public function run(): void
    {
        Public_record::create([
            'id_pharma' => 1,
            'id_warehouse' => 1,
            'id_driver' => 1,
            'id_user' => 1,
        ]);
    }
}