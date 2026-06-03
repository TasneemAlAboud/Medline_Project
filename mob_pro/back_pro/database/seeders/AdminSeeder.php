<?php

namespace Database\Seeders;

use Illuminate\Database\Seeder;
use App\Models\User;
use Illuminate\Support\Facades\Hash;

class AdminSeeder extends Seeder
{
    public function run(): void
    {
        User::create([
            'FirstName' => 'Admin',
            'lastName' => 'User',
            'UsPhone' => '0998888888',
            'email' => 'admin@example.com',
            'password' => Hash::make('admin123'),
            'role' => 0,
            'image' => 'public/uploads/default-admin.jpg',
        ]);
    }
}