@extends('praktikum.layout')

@section('title', 'Praktikum Authentication & Authorization')

@section('content')
    @auth
        <div class="card shadow-sm border-0 mb-4">
            <div class="card-body">
                <div class="d-flex flex-wrap justify-content-between align-items-center gap-3">
                    <div>
                        <h5 class="mb-1">{{ auth()->user()->name }}</h5>
                        <span class="badge bg-primary">
                            {{ strtoupper(auth()->user()->role) }}
                        </span>
                    </div>

                    <form method="POST" action="{{ route('logout') }}">
                        @csrf
                        <button type="submit" class="btn btn-outline-danger btn-sm">
                            Keluar
                        </button>
                    </form>
                </div>

                <hr>

                <nav class="nav nav-pills flex-wrap gap-2">
                    <a class="nav-link" href="{{ route('praktikum.auth.dashboard') }}">Dashboard</a>

                    @can('viewAny', \App\Models\Post::class)
                        <a class="nav-link" href="{{ route('praktikum.auth.posts.index') }}">Pengumuman</a>
                    @endcan

                    @can('view-admin-dashboard')
                        <a class="nav-link" href="{{ route('praktikum.auth.users') }}">Pengguna</a>
                    @endcan

                    @can('reports.view')
                        <a class="nav-link" href="{{ route('praktikum.auth.reports') }}">Laporan</a>
                    @endcan
                </nav>
            </div>
        </div>
    @endauth

    @if (session('status'))
        <div class="alert alert-success">{{ session('status') }}</div>
    @endif

    @yield('praktikum-auth')
@endsection
