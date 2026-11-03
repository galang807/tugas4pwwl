<?php

namespace Tests\Feature;

use App\Models\Dosen;
use App\Models\KelasKuliah;
use App\Models\Krs;
use App\Models\Mahasiswa;
use App\Models\MataKuliah;
use App\Models\ProgramStudi;
use App\Services\KrsService;
use Illuminate\Foundation\Testing\RefreshDatabase;
use Tests\TestCase;

class KrsTransactionTest extends TestCase
{
    use RefreshDatabase;

    public function test_krs_berhasil_dibuat_dengan_tiga_detail(): void
    {
        $prodi = ProgramStudi::factory()->create();

        $mahasiswa = Mahasiswa::factory()->create([
            'program_studi_id' => $prodi->id,
        ]);

        $dosen = Dosen::factory()->create();
        $mataKuliah = MataKuliah::factory()->count(3)->create();

        $kelasIds = [];

        foreach ($mataKuliah as $mk) {
            $kelas = KelasKuliah::factory()->create([
                'mata_kuliah_id' => $mk->id,
                'dosen_id' => $dosen->id,
            ]);

            $kelasIds[] = $kelas->id;
        }

        $krs = app(KrsService::class)->buatKrs([
            'mahasiswa_id' => $mahasiswa->id,
            'tahun_akademik' => '2026/2027',
            'semester' => 'ganjil',
            'kelas_kuliah_ids' => $kelasIds,
        ]);

        $this->assertDatabaseHas('krs', [
            'id' => $krs->id,
            'mahasiswa_id' => $mahasiswa->id,
        ]);

        $this->assertDatabaseCount('krs_details', 3);
    }

    public function test_transaksi_rollback_jika_detail_gagal(): void
    {
        $prodi = ProgramStudi::factory()->create();

        $mahasiswa = Mahasiswa::factory()->create([
            'program_studi_id' => $prodi->id,
        ]);

        $this->expectException(\Illuminate\Database\QueryException::class);

        try {
            app(KrsService::class)->buatKrs([
                'mahasiswa_id' => $mahasiswa->id,
                'tahun_akademik' => '2026/2027',
                'semester' => 'ganjil',
                'kelas_kuliah_ids' => [999999],
            ]);
        } finally {
            $this->assertDatabaseMissing('krs', [
                'mahasiswa_id' => $mahasiswa->id,
                'tahun_akademik' => '2026/2027',
                'semester' => 'ganjil',
            ]);
        }
    }
}