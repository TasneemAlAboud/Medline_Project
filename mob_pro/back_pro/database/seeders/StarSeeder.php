<?php

namespace Database\Seeders;

use Illuminate\Database\Seeder;
use App\Models\Star;

class StarSeeder extends Seeder
{
    public function run(): void
    {
        for ($i = 1; $i <= 5; $i++) {
            Star::create(['number' => $i]);
        }
    }
}