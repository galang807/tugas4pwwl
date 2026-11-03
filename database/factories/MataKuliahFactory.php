<?php

namespace Database\Factories;

use Illuminate\Database\Eloquent\Factories\Factory;

class MataKuliahFactory extends Factory
{
    public function definition(): array
    {
        return [
            'kode' => fake()->unique()->bothify('MK###'),
            'nama' => fake()->words(3, true),
            'sks' => fake()->randomElement([2, 3, 4]),
            'semester' => fake()->numberBetween(1, 8),
            'semester_rekomendasi' => fake()->numberBetween(1, 8),
            'aktif' => true,
        ];
    }
}