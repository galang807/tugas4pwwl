<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class MataKuliah extends Model
{
    use HasFactory;

    protected $fillable = [
        'kode',
        'nama',
        'sks',
        'semester',
        'semester_rekomendasi',
        'aktif',
    ];

    public function kelasKuliahs()
    {
        return $this->hasMany(KelasKuliah::class);
    }
}