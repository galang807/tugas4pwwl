<?php

namespace Database\Seeders;

use App\Models\ProgramStudi;
use Illuminate\Database\Seeder;

class ProgramStudiSeeder extends Seeder
{
    public function run(): void
    {
        ProgramStudi::firstOrCreate(
            ['kode' => 'SI'],
            [
                'nama' => 'Sistem Informasi',
                'jenjang' => 'S1',
                'aktif' => true,
            ]
        );

        ProgramStudi::firstOrCreate(
            ['kode' => 'TI'],
            [
                'nama' => 'Teknik Informatika',
                'jenjang' => 'S1',
                'aktif' => true,
            ]
        );

        ProgramStudi::firstOrCreate(
            ['kode' => 'MI'],
            [
                'nama' => 'Manajemen Informatika',
                'jenjang' => 'D3',
                'aktif' => true,
            ]
        );
    }
}