<?php

namespace Database\Factories;

use Illuminate\Database\Eloquent\Factories\Factory;

class MataKuliahFactory extends Factory
{
    public function definition(): array
    {
        $mataKuliah = [
            'Pemrograman Web',
            'Basis Data',
            'Analisis Sistem Informasi',
            'Rekayasa Perangkat Lunak',
            'Manajemen Proyek',
            'Jaringan Komputer',
            'Sistem Informasi Manajemen',
            'Pemrograman Mobile',
            'Data Mining',
            'Keamanan Sistem Informasi',
            'Enterprise Resource Planning',
            'Interaksi Manusia dan Komputer',
            'Algoritma dan Struktur Data',
            'Metodologi Penelitian',
            'Kecerdasan Buatan',
        ];

        return [
            'kode' => fake()->unique()->bothify('MK###'),
            'nama' => fake()->unique()->randomElement($mataKuliah),
            'sks' => fake()->randomElement([2, 3, 4]),
            'semester' => fake()->numberBetween(1, 8),
            'semester_rekomendasi' => fake()->numberBetween(1, 8),
            'aktif' => true,
        ];
    }
}