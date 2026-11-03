<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        Schema::table('mahasiswas', function (Blueprint $table) {
            $table->foreignId('program_studi_id')
                ->nullable()
                ->constrained('program_studis')
                ->restrictOnDelete();

            $table->unsignedSmallInteger('angkatan')->nullable();

            $table->index(
                ['program_studi_id', 'angkatan'],
                'mahasiswa_prodi_angkatan_index'
            );
        });
    }

    public function down(): void
    {
        Schema::table('mahasiswas', function (Blueprint $table) {
            $table->dropIndex('mahasiswa_prodi_angkatan_index');
            $table->dropForeign(['program_studi_id']);
            $table->dropColumn(['program_studi_id', 'angkatan']);
        });
    }
};