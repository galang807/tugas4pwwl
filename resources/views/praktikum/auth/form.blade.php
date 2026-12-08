@extends('praktikum.auth.layout')

@section('title', $post->exists ? 'Edit Pengumuman' : 'Buat Pengumuman')

@section('praktikum-auth')
<div class="row justify-content-center">
    <div class="col-lg-8">
        <div class="card shadow-sm border-0">
            <div class="card-body p-4">

                <h3 class="mb-4">
                    {{ $post->exists ? 'Edit Pengumuman' : 'Buat Pengumuman' }}
                </h3>

                <form method="POST"
                    action="{{ $post->exists
                        ? route('praktikum.auth.posts.update', $post)
                        : route('praktikum.auth.posts.store') }}">

                    @csrf

                    @if ($post->exists)
                        @method('PUT')
                    @endif

                    <div class="mb-3">
                        <label for="title" class="form-label">
                            Judul Pengumuman
                        </label>
                        <input type="text" name="title" id="title"
                            class="form-control @error('title') is-invalid @enderror"
                            value="{{ old('title', $post->title) }}"
                            maxlength="150" required>

                        @error('title')
                            <div class="invalid-feedback">{{ $message }}</div>
                        @enderror
                    </div>

                    <div class="mb-3">
                        <label for="body" class="form-label">
                            Isi Pengumuman
                        </label>
                        <textarea name="body" id="body" rows="7"
                            maxlength="5000"
                            class="form-control @error('body') is-invalid @enderror"
                            required>{{ old('body', $post->body) }}</textarea>

                        @error('body')
                            <div class="invalid-feedback">{{ $message }}</div>
                        @enderror
                    </div>

                    <div class="d-flex gap-2">
                        <button type="submit" class="btn btn-primary">
                            Simpan
                        </button>
                        <a href="{{ route('praktikum.auth.posts.index') }}"
                            class="btn btn-outline-secondary">
                            Batal
                        </a>
                    </div>

                </form>
            </div>
        </div>
    </div>
</div>
@endsection
