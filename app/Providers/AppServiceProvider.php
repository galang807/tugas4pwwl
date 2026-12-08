<?php

namespace App\Providers;

use Illuminate\Support\ServiceProvider;
use Illuminate\Support\Facades\Gate;
use Illuminate\Support\Facades\RateLimiter;
use Illuminate\Cache\RateLimiting\Limit;
use Illuminate\Http\Request;
use Illuminate\Support\Str;

class AppServiceProvider extends ServiceProvider
{
    public function register(): void
    {
        //
    }

    public function boot(): void
    {
        Gate::define('view-admin-dashboard', function ($user) {
            return $user->hasRole('admin');
        });

        Gate::define('reports.view', function ($user) {
            return $user->hasPermissionTo('reports.view');
        });

        RateLimiter::for('praktikum-login', function (Request $request) {
            return Limit::perMinute(5)->by(
                Str::transliterate(
                    Str::lower($request->input('email')) . '|' . $request->ip()
                )
            );
        });
    }
}
