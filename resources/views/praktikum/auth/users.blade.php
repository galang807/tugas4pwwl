@extends('praktikum.auth.layout')

@section('title', 'Daftar Pengguna')

@section('praktikum-auth')
<div class="card shadow-sm border-0">
    <div class="card-body p-4">

        <h3 class="mb-1">Daftar Pengguna</h3>
        <p class="text-muted mb-4">
            Informasi akun pengguna sistem akademik.
        </p>

        <div class="table-responsive">
            <table class="table table-hover align-middle">
                <thead class="table-light">
                    <tr>
                        <th>No.</th>
                        <th>Nama</th>
                        <th>Email</th>
                        <th>Role</th>
                    </tr>
                </thead>

                <tbody>
                    @forelse ($users as $user)
                        <tr>
                            <td>{{ $users->firstItem() + $loop->index }}</td>
                            <td>{{ $user->name }}</td>
                            <td>{{ $user->email }}</td>
                            <td>
                                @if ($user->role === 'admin')
                                    <span class="badge bg-danger">Admin</span>
                                @elseif ($user->role === 'staff')
                                    <span class="badge bg-success">Staff</span>
                                @else
                                    <span class="badge bg-primary">Mahasiswa</span>
                                @endif
                            </td>
                        </tr>
                    @empty
                        <tr>
                            <td colspan="4" class="text-center text-muted py-4">
                                Belum ada pengguna.
                            </td>
                        </tr>
                    @endforelse
                </tbody>
            </table>
        </div>

        {{ $users->links('pagination::simple-default') }}

    </div>
</div>
@endsection
