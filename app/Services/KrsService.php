<?php

namespace App\Services;

use App\Models\Krs;
use Illuminate\Support\Facades\DB;

class KrsService
{
    public function buatKrs(array $data): Krs
    {
        return DB::transaction(function () use ($data) {

            $krs = Krs::create([
                'mahasiswa_id' => $data['mahasiswa_id'],
                'tahun_akademik' => $data['tahun_akademik'],
                'semester' => $data['semester'],
                'status' => 'draft',
            ]);

            foreach ($data['kelas_kuliah_ids'] as $kelasId) {
                $krs->details()->create([
                    'kelas_kuliah_id' => $kelasId,
                ]);
            }

            return $krs->load([
                'mahasiswa',
                'details.kelasKuliah.mataKuliah',
                'details.kelasKuliah.dosen',
            ]);
        });
    }
}