<?php

namespace Database\Seeders;

use Illuminate\Database\Seeder;
use App\Models\Complaint_user;
use App\Models\Complaint_pharma;
use App\Models\Complaint_driver;
use App\Models\Complaint_warehouse;

class ComplaintSeeder extends Seeder
{
    public function run(): void
    {
        Complaint_user::create([
            'id_user' => 1,
            'category_user' => 'Delivery Issue',
            'description' => 'Late delivery',
            'his_phone' => '0912345678',
            'his_email' => 'user@example.com',
        ]);

        Complaint_pharma::create([
            'id_pharma' => 1,
            'category_user' => 'Service Quality',
            'description' => 'Medicine not available',
            'his_phone' => '0912345678',
            'his_email' => 'pharma@example.com',
        ]);

        Complaint_driver::create([
            'id_driver' => 1,
            'category_user' => 'Behavior',
            'description' => 'Rude behavior',
            'his_phone' => '0911223344',
            'his_email' => 'driver@example.com',
        ]);

        Complaint_warehouse::create([
            'id_warehouse' => 1,
            'category_user' => 'Stock Issue',
            'description' => 'Medicine out of stock',
            'his_phone' => '0922334455',
            'his_email' => 'warehouse@example.com',
        ]);
    }
}