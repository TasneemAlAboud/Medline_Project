<?php

namespace Database\Seeders;

use Illuminate\Database\Seeder;
use App\Models\FavoretAdmin;

class FavoretAdminSeeder extends Seeder
{
    public function run(): void
    {
        FavoretAdmin::create([
            'id_pharma' => 1,
            'recommeded' => 'yes',
        ]);
    }
}