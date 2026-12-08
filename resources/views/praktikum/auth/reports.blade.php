@extends('praktikum.auth.layout')

@section('title', 'Laporan Pengumuman')

@section('praktikum-auth')
<div class="card shadow-sm border-0">
    <div class="card-body p-4">

        <h3 class="mb-1">Laporan Pengumuman</h3>
        <p class="text-muted mb-4">
            Ringkasan data pengumuman akademik.
        </p>

        <div class="row">
            <div class="col-md-6 col-lg-4">
                <div class="card border-primary">
                    <div class="card-body">
                        <p class="text-muted mb-2">Total Pengumuman</p>
                        <h2 class="text-primary mb-0">
                            {{ $postCount }}
                        </h2>
                    </div>
                </div>
            </div>
        </div>

    </div>
</div>
@endsection
