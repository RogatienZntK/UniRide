<?php

use Illuminate\Foundation\Application;
use Illuminate\Foundation\Configuration\{Exceptions, Middleware};
use App\Http\Middleware\{CheckProfilComplete, CheckDelegueVerifie, CheckAdmin};
use App\Exceptions\Handler;

return Application::configure(basePath: dirname(__DIR__))
    ->withRouting(
        api: __DIR__.'/../routes/api.php',
        apiPrefix: 'api',
        commands: __DIR__.'/../routes/console.php',
        health: '/up',
    )
    ->withMiddleware(function (Middleware $middleware) {
        // Middleware aliases
        $middleware->alias([
            'profil.complete'   => CheckProfilComplete::class,
            'delegue.verifie'   => CheckDelegueVerifie::class,
            'admin'             => CheckAdmin::class,
        ]);

        // Ajouter sanctum stateful si besoin (SPA)
        $middleware->statefulApi();
    })
    ->withExceptions(function (Exceptions $exceptions) {
        // Utiliser notre Handler personnalisé
        $exceptions->renderable(function (Throwable $e, $request) {
            if ($request->is('api/*') || $request->wantsJson()) {
                return app(Handler::class)->render($request, $e);
            }
        });
    })->create();
