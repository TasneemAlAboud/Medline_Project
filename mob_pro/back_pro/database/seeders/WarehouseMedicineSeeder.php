<?php

namespace Database\Seeders;

use Illuminate\Database\Seeder;
use App\Models\Warehouse_medicine;

class WarehouseMedicineSeeder extends Seeder
{
    public function run(): void
    {
        Warehouse_medicine::create([
            'name_medicine' => 'Paracetamol Bulk',
            'name_company' => 'ABC Pharma',
            'price' => 450,
            'quantety' => 500,
            'image' => 'public/uploads/wamedicine1.jpg',
        ]);

        Warehouse_medicine::create([
            'name_medicine' => 'Ibuprofen Bulk',
            'name_company' => 'XYZ Pharma',
            'price' => 700,
            'quantety' => 300,
            'image' => 'public/uploads/wamedicine2.jpg',
        ]);

        Warehouse_medicine::create([
            'name_medicine' => 'Amoxicillin Bulk',
            'name_company' => 'MediCorp',
            'price' => 1100,
            'quantety' => 200,
            'image' => 'public/uploads/wamedicine3.jpg',
        ]);

        Warehouse_medicine::create([
            'name_medicine' => 'Vitamin C Bulk',
            'name_company' => 'VitaPharma',
            'price' => 350,
            'quantety' => 400,
            'image' => 'public/uploads/wamedicine4.jpg',
        ]);

        Warehouse_medicine::create([
            'name_medicine' => 'Omega-3 Bulk',
            'name_company' => 'FishOil Co',
            'price' => 800,
            'quantety' => 250,
            'image' => 'public/uploads/wamedicine5.jpg',
        ]);
    }
}