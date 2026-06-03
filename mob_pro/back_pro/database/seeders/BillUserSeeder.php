<?php

namespace Database\Seeders;

use Illuminate\Database\Seeder;
use App\Models\BillUser;

class BillUserSeeder extends Seeder
{
    public function run(): void
    {
        BillUser::create([
            'id_user' => 1,
            'statebill' => 'accept',
        ]);

        BillUser::create([
            'id_user' => 1,
            'statebill' => 'accept',
        ]);

        BillUser::create([
            'id_user' => 2,
            'statebill' => 'NotYetDetermined',
        ]);

        BillUser::create([
            'id_user' => 1,
            'statebill' => 'disallow',
        ]);
    }
}