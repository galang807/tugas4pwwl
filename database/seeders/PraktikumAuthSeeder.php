<?php

namespace Database\Seeders;

use App\Models\Permission;
use App\Models\Role;
use App\Models\User;
use Illuminate\Database\Seeder;

class PraktikumAuthSeeder extends Seeder
{
    public function run(): void
    {
        $reports = Permission::firstOrCreate(
            ['name' => 'reports.view'],
            ['label' => 'Lihat laporan pengumuman']
        );

        $roles = [
            'admin' => 'Administrator',
            'staff' => 'Staff Akademik',
            'user' => 'Mahasiswa',
        ];

        foreach ($roles as $name => $label) {
            $role = Role::firstOrCreate(
                ['name' => $name],
                ['label' => $label]
            );

            if (in_array($name, ['admin', 'staff'])) {
                $role->permissions()->syncWithoutDetaching([$reports->id]);
            }

            if (app()->environment(['local', 'testing'])) {
                $user = User::firstOrCreate(
                    ['email' => $name . '@example.test'],
                    [
                        'name' => $label,
                        'password' => 'password',
                    ]
                );

                $user->role = $name;
                $user->save();
            }
        }
    }
}

