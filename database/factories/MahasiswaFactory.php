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

        $namaDepan = [
            'Andi', 'Budi', 'Dimas', 'Rizky', 'Agus',
            'Dewi', 'Siti', 'Putri', 'Rina', 'Indah',
            'Fajar', 'Yoga', 'Reza', 'Ayu', 'Wulan',
            'Bayu', 'Rendi', 'Citra', 'Dian', 'Rafi'
        ];

        $namaBelakang = [
            'Pratama', 'Saputra', 'Wijaya', 'Permana',
            'Nugraha', 'Lestari', 'Kusuma', 'Ramadhan',
            'Setiawan', 'Purnama'
        ];

        return [
            'program_studi_id' => $prodi->id,
            'angkatan' => fake()->numberBetween(2022, 2026),
            'nim' => fake()->unique()->numerify('##########'),
            'nama' => fake()->randomElement($namaDepan) . ' ' .
                      fake()->randomElement($namaBelakang),
            'email' => fake()->unique()->safeEmail(),
            'prodi' => $prodi->nama,
            'semester' => fake()->numberBetween(1, 8),
            'aktif' => true,
        ];
    }
}