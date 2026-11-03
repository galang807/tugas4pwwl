<?php

namespace Database\Factories;

use App\Models\Mahasiswa;
use App\Models\ProgramStudi;
use Illuminate\Database\Eloquent\Factories\Factory;

class MahasiswaFactory extends Factory
{
    protected $model = Mahasiswa::class;

    public function definition(): array
    {
        $prodi = ProgramStudi::inRandomOrder()->first();

        return [
            'program_studi_id' => $prodi->id,
            'angkatan' => fake()->numberBetween(2022, 2026),
            'nim' => fake()->unique()->numerify('##########'),
            'nama' => fake()->name(),
            'email' => fake()->unique()->safeEmail(),
            'prodi' => $prodi->nama,
            'semester' => fake()->numberBetween(1, 8),
            'aktif' => true,
        ];
    }
}