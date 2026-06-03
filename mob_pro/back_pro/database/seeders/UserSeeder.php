<?php

namespace Database\Seeders;

use Illuminate\Database\Seeder;
use App\Models\User;
use Illuminate\Support\Facades\Hash;

class UserSeeder extends Seeder
{
    public function run(): void
    {
        User::create([
            'FirstName' => 'John',
            'lastName' => 'Doe',
            'UsPhone' => '0912345678',
            'email' => 'user@example.com',
            'password' => Hash::make('password123'),
            'image' => 'public/uploads/default-user.jpg',
        ]);

        User::create([
            'FirstName' => 'Jane',
            'lastName' => 'Smith',
            'UsPhone' => '0987654321',
            'email' => 'jane@example.com',
            'password' => Hash::make('password123'),
            'image' => 'public/uploads/default-user.jpg',
        ]);

        User::create([
            'FirstName' => 'Mike',
            'lastName' => 'Johnson',
            'UsPhone' => '0923456789',
            'email' => 'mike@example.com',
            'password' => Hash::make('password123'),
            'image' => 'public/uploads/default-user.jpg',
        ]);

        User::create([
            'FirstName' => 'Sarah',
            'lastName' => 'Williams',
            'UsPhone' => '0934567890',
            'email' => 'sarah@example.com',
            'password' => Hash::make('password123'),
            'image' => 'public/uploads/default-user.jpg',
        ]);

        User::create([
            'FirstName' => 'Ali',
            'lastName' => 'Hassan',
            'UsPhone' => '0945678901',
            'email' => 'ali@example.com',
            'password' => Hash::make('password123'),
            'image' => 'public/uploads/default-user.jpg',
        ]);

        User::create([
            'FirstName' => 'Mona',
            'lastName' => 'Khalil',
            'UsPhone' => '0956789012',
            'email' => 'mona@example.com',
            'password' => Hash::make('password123'),
            'image' => 'public/uploads/default-user.jpg',
        ]);
    }
}