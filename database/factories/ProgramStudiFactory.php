<?php

namespace Database\Factories;

use Illuminate\Database\Eloquent\Factories\Factory;

class ProgramStudiFactory extends Factory
{
    public function definition(): array
    {
        return [
            'kode' => fake()->unique()->bothify('SI####'),
            'nama' => fake()->randomElement([
                'Sistem Informasi',
                'Teknik Informatika',
                'Manajemen Informatika',
            ]),
            'jenjang' => 'S1',
            'aktif' => true,
        ];
    }
}