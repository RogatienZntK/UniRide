<?php

namespace App\Http\Middleware;

use Closure;
use Illuminate\Http\Request;
use Symfony\Component\HttpFoundation\Response;

class CheckProfilComplete
{
    public function handle(Request $request, Closure $next): Response
    {
        if (!$request->user()?->profil_complete) {
            return response()->json([
                'success' => false,
                'message' => 'Veuillez compléter votre profil avant de continuer.',
                'redirect'=> 'setup/step1',
            ], 403);
        }

        return $next($request);
    }
}
