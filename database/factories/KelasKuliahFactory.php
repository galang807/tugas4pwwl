<?php

namespace Database\Factories;

use App\Models\KelasKuliah;
use App\Models\MataKuliah;
use App\Models\Dosen;
use Illuminate\Database\Eloquent\Factories\Factory;

class KelasKuliahFactory extends Factory
{
    protected $model = KelasKuliah::class;

    public function definition(): array
    {
        $mataKuliah = MataKuliah::inRandomOrder()->first();
        $dosen = Dosen::inRandomOrder()->first();

        return [
            'mata_kuliah_id' => $mataKuliah->id,
            'dosen_id' => $dosen?->id,
            'nama_kelas' => fake()->unique()->bothify('K##'),
            'tahun_akademik' => '2026/2027',
            'semester' => fake()->randomElement(['ganjil', 'genap']),
            'kapasitas' => 30,
        ];
    }
}