<?php

namespace Database\Seeders;

use Illuminate\Database\Seeder;
use App\Models\Pharma_medicine;

class PharmaMedicineSeeder extends Seeder
{
    public function run(): void
    {
        Pharma_medicine::create([
            'name_medicine' => 'Paracetamol',
            'name_company' => 'ABC Pharma',
            'price' => 500,
            'quantety' => 100,
            'prescription_requierd' => 'null',
            'image' => 'public/uploads/medicine1.jpg',
        ]);

        Pharma_medicine::create([
            'name_medicine' => 'Ibuprofen',
            'name_company' => 'XYZ Pharma',
            'price' => 750,
            'quantety' => 75,
            'prescription_requierd' => 'null',
            'image' => 'public/uploads/medicine2.jpg',
        ]);

        Pharma_medicine::create([
            'name_medicine' => 'Amoxicillin',
            'name_company' => 'MediCorp',
            'price' => 1200,
            'quantety' => 50,
            'prescription_requierd' => 'yes',
            'image' => 'public/uploads/medicine3.jpg',
        ]);

        Pharma_medicine::create([
            'name_medicine' => 'Cough Syrup',
            'name_company' => 'HealthCo',
            'price' => 900,
            'quantety' => 60,
            'prescription_requierd' => 'null',
            'image' => 'public/uploads/medicine4.jpg',
        ]);

        Pharma_medicine::create([
            'name_medicine' => 'Vitamin C',
            'name_company' => 'VitaPharma',
            'price' => 400,
            'quantety' => 200,
            'prescription_requierd' => 'null',
            'image' => 'public/uploads/medicine5.jpg',
        ]);

        Pharma_medicine::create([
            'name_medicine' => 'Omega-3',
            'name_company' => 'FishOil Co',
            'price' => 850,
            'quantety' => 80,
            'prescription_requierd' => 'null',
            'image' => 'public/uploads/medicine6.jpg',
        ]);

        Pharma_medicine::create([
            'name_medicine' => 'Blood Pressure Tablet',
            'name_company' => 'HeartCare',
            'price' => 1500,
            'quantety' => 40,
            'prescription_requierd' => 'yes',
            'image' => 'public/uploads/medicine7.jpg',
        ]);

        Pharma_medicine::create([
            'name_medicine' => 'Diabetes Medicine',
            'name_company' => 'SugarControl',
            'price' => 2000,
            'quantety' => 30,
            'prescription_requierd' => 'yes',
            'image' => 'public/uploads/medicine8.jpg',
        ]);

        Pharma_medicine::create([
            'name_medicine' => 'Antibiotic Capsule',
            'name_company' => 'CureAll',
            'price' => 1100,
            'quantety' => 55,
            'prescription_requierd' => 'yes',
            'image' => 'public/uploads/medicine9.jpg',
        ]);

        Pharma_medicine::create([
            'name_medicine' => 'Pain Relief Gel',
            'name_company' => 'RelaxPharma',
            'price' => 600,
            'quantety' => 90,
            'prescription_requierd' => 'null',
            'image' => 'public/uploads/medicine10.jpg',
        ]);

        Pharma_medicine::create([
            'name_medicine' => 'Allergy Pills',
            'name_company' => 'AllerStop',
            'price' => 950,
            'quantety' => 65,
            'prescription_requierd' => 'null',
            'image' => 'public/uploads/medicine11.jpg',
        ]);

        Pharma_medicine::create([
            'name_medicine' => 'Sleeping Tablets',
            'name_company' => 'RestWell',
            'price' => 1300,
            'quantety' => 45,
            'prescription_requierd' => 'yes',
            'image' => 'public/uploads/medicine12.jpg',
        ]);
    }
}