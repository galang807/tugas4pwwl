@extends('praktikum.auth.layout')

@section('title', 'Pengumuman Akademik')

@section('praktikum-auth')
<div class="card shadow-sm border-0">
    <div class="card-body p-4">

        <div class="d-flex flex-wrap justify-content-between align-items-center mb-4 gap-2">
            <div>
                <h3 class="mb-1">Pengumuman Akademik</h3>
                <p class="text-muted mb-0">
                    Daftar informasi dan pengumuman akademik.
                </p>
            </div>

            @can('create', \App\Models\Post::class)
                <a href="{{ route('praktikum.auth.posts.create') }}"
                   class="btn btn-primary">
                    + Buat Pengumuman
                </a>
            @endcan
        </div>

        <div class="table-responsive">
            <table class="table table-hover align-middle">
                <thead class="table-light">
                    <tr>
                        <th>No.</th>
                        <th>Judul Pengumuman</th>
                        <th>Penulis</th>
                        <th>Tanggal</th>
                    </tr>
                </thead>

                <tbody>
                    @forelse ($posts as $post)
                        <tr>
                            <td>{{ $loop->iteration }}</td>
                            <td>
                                <a href="{{ route('praktikum.auth.posts.show', $post) }}"
                                   class="text-decoration-none fw-semibold">
                                    {{ $post->title }}
                                </a>
                            </td>
                            <td>{{ $post->author->name }}</td>
                            <td>{{ $post->created_at->format('d-m-Y') }}</td>
                        </tr>
                    @empty
                        <tr>
                            <td colspan="4" class="text-center text-muted py-4">
                                Belum ada pengumuman akademik.
                            </td>
                        </tr>
                    @endforelse
                </tbody>
            </table>
        </div>

        {{ $posts->links('pagination::simple-default') }}

    </div>
</div>
@endsection
