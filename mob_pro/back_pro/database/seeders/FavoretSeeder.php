<?php

namespace Database\Seeders;

use Illuminate\Database\Seeder;
use App\Models\Favoret;
use App\Models\FavoretAdmin;

class FavoretSeeder extends Seeder
{
    public function run(): void
    {
        Favoret::create([
            'id_user' => 1,
            'id_pharma' => 1,
            'favoret' => 'yes',
        ]);

        Favoret::create([
            'id_user' => 1,
            'id_pharma' => 2,
            'favoret' => 'yes',
        ]);
    }
}