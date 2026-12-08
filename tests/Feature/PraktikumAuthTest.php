<?php

namespace Tests\Feature;

use App\Models\Post;
use App\Models\User;
use Illuminate\Foundation\Testing\RefreshDatabase;
use Illuminate\Support\Facades\Hash;
use Tests\TestCase;

class PraktikumAuthTest extends TestCase
{
    use RefreshDatabase;

    public function test_guest_can_log_in_and_out(): void
    {
        $user = User::factory()->create([
            'email' => 'admin@example.test',
            'password' => Hash::make('password'),
            'role' => 'admin',
        ]);

        $this->post('/login', [
            'email' => 'admin@example.test',
            'password' => 'password',
        ]);

        $this->assertAuthenticatedAs($user);

        $this->post('/logout')->assertRedirect('/login');

        $this->assertGuest();
    }

    public function test_role_permission_and_ownership_are_enforced_on_routes(): void
    {
        $admin = User::factory()->create(['role' => 'admin']);
        $staff = User::factory()->create(['role' => 'staff']);
        $user = User::factory()->create(['role' => 'user']);

        $staffPost = $staff->posts()->create([
            'title' => 'Post Staff',
            'body' => 'Isi post staff',
        ]);

        $this->actingAs($staff)
            ->get('/praktikum/auth/users')
            ->assertForbidden();

        $this->actingAs($user)
            ->get('/praktikum/auth/reports')
            ->assertForbidden();

        $this->actingAs($user)
            ->get('/praktikum/auth/posts/' . $staffPost->id . '/edit')
            ->assertForbidden();

        $this->actingAs($staff)
            ->put('/praktikum/auth/posts/' . $staffPost->id, [
                'title' => 'Post Staff Diubah',
                'body' => 'Isi post diperbarui',
            ])
            ->assertRedirect();

        $this->assertDatabaseHas('posts', [
            'id' => $staffPost->id,
            'title' => 'Post Staff Diubah',
        ]);

        $this->actingAs($staff)
            ->delete('/praktikum/auth/posts/' . $staffPost->id)
            ->assertForbidden();

        $this->actingAs($admin)
            ->delete('/praktikum/auth/posts/' . $staffPost->id)
            ->assertRedirect();

        $this->assertDatabaseMissing('posts', [
            'id' => $staffPost->id,
        ]);
    }

    public function test_login_attempts_are_rate_limited(): void
    {
        User::factory()->create([
            'email' => 'admin@example.test',
            'password' => Hash::make('password'),
            'role' => 'admin',
        ]);

        for ($i = 0; $i < 5; $i++) {
            $this->post('/login', [
                'email' => 'admin@example.test',
                'password' => 'wrong-password',
            ]);
        }

        $this->post('/login', [
            'email' => 'admin@example.test',
            'password' => 'wrong-password',
        ])->assertStatus(429);
    }
}