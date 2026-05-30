<?php

use Illuminate\Support\Facades\Route;

/*
|--------------------------------------------------------------------------
| API Routes — UniRide
|--------------------------------------------------------------------------
| Toutes les routes API sont préfixées /api/v1/
| Versioning : v1 = version actuelle
*/

Route::prefix('v1')->group(base_path('routes/api_v1.php'));
