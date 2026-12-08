@extends('praktikum.auth.layout')

@section('title', 'Dashboard Praktikum')

@section('praktikum-auth')

<div class="card shadow-sm border-0">
    <div class="card-body p-4">

        @switch(auth()->user()->role)

            @case('admin')
                <h3 class="text-primary">Dashboard Admin</h3>
                <p class="text-muted mb-0">
                    Kelola pengumuman, lihat daftar pengguna, dan laporan.
                </p>
                @break

            @case('staff')
                <h3 class="text-success">Dashboard Staff</h3>
                <p class="text-muted mb-0">
                    Buat pengumuman, ubah pengumuman yang Anda buat,
                    dan lihat laporan.
                </p>
                @break

            @default
                <h3 class="text-info">Dashboard Mahasiswa</h3>
                <p class="text-muted mb-0">
                    Baca pengumuman akademik melalui menu Pengumuman.
                </p>

        @endswitch

    </div>
</div>

@endsection
