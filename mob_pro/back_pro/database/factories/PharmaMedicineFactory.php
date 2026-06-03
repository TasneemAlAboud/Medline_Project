<?php

namespace Database\Factories;

use Illuminate\Database\Eloquent\Factories\Factory;

class PharmaMedicineFactory extends Factory
{
    public function definition(): array
    {
        return [
            'name_medicine' => fake()->word() . ' Tablet',
            'name_company' => fake()->company(),
            'price' => fake()->numberBetween(100, 5000),
            'quantety' => fake()->numberBetween(10, 500),
            'prescription_requierd' => fake()->randomElement(['yes', 'null']),
        ];
    }
}