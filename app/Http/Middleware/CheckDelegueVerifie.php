<?php

namespace App\Http\Middleware;

use Closure;
use Illuminate\Http\Request;
use Symfony\Component\HttpFoundation\Response;

class CheckDelegueVerifie
{
    public function handle(Request $request, Closure $next): Response
    {
        if (!$request->user()?->is_delegue && !$request->user()?->is_admin) {
            return response()->json([
                'success' => false,
                'message' => 'Seuls les délégués vérifiés peuvent publier des annonces.',
            ], 403);
        }

        return $next($request);
    }
}
