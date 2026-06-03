<?php

namespace Database\Seeders;

use Illuminate\Database\Seeder;
use App\Models\User_request;
use App\Models\userRequestRasheta;
use App\Models\Break_user_request_medicine_ph;

class UserRequestSeeder extends Seeder
{
    public function run(): void
    {
        User_request::create([
            'id_user' => 1,
            'bill_user_id' => 1,
        ]);

        User_request::create([
            'id_user' => 1,
            'bill_user_id' => 2,
        ]);

        userRequestRasheta::create([
            'image_rasheta' => 'public/uploads/rasheta1.jpg',
            'id_user' => 1,
            'id_pharma' => 1,
            'bill_user_id' => 1,
        ]);

        Break_user_request_medicine_ph::create([
            'id_user_request' => 1,
            'id_ph_medicine' => 1,
            'quantety' => 2,
        ]);
    }
}