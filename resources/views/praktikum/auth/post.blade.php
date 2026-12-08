
@extends('praktikum.auth.layout')

@section('title', 'Detail Pengumuman')

@section('praktikum-auth')
<div class="card shadow-sm border-0">
    <div class="card-body p-4">

        <div class="d-flex justify-content-between align-items-start flex-wrap gap-2">
            <h3 class="mb-3">{{ $post->title }}</h3>

            <a href="{{ route('praktikum.auth.posts.index') }}"
               class="btn btn-outline-secondary btn-sm">
                Kembali
            </a>
        </div>

        <div class="text-muted small mb-4">
            Ditulis oleh {{ $post->author->name }}
            | {{ $post->created_at->format('d-m-Y H:i') }}
        </div>

        <hr>

        <div style="white-space: pre-wrap;">{{ $post->body }}</div>

        <hr>

        @can('update', $post)
            <a href="{{ route('praktikum.auth.posts.edit', $post) }}"
               class="btn btn-warning">
                Edit Pengumuman
            </a>
        @endcan

        @can('delete', $post)
            <form method="POST"
                  action="{{ route('praktikum.auth.posts.destroy', $post) }}"
                  class="d-inline"
                  onsubmit="return confirm('Yakin ingin menghapus pengumuman ini?')">
                @csrf
                @method('DELETE')

                <button type="submit" class="btn btn-danger">
                    Hapus Pengumuman
                </button>
            </form>
        @endcan

    </div>
</div>
@endsection
