<?php

namespace Database\Seeders;

use App\Models\KelasKuliah;
use Illuminate\Database\Seeder;

class KelasKuliahSeeder extends Seeder
{
    public function run(): void
    {
        KelasKuliah::factory()->count(10)->create();
    }
}