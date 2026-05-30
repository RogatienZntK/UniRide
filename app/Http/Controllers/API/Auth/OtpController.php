<?php

namespace App\Http\Controllers\API\Auth;

use App\Http\Controllers\Controller;
use App\Http\Requests\Auth\SendOtpRequest;
use App\Http\Requests\Auth\VerifyOtpRequest;
use App\Http\Resources\Auth\UserResource;
use App\Services\Auth\OtpService;
use App\Traits\ApiResponseTrait;

class OtpController extends Controller
{
    use ApiResponseTrait;

    public function __construct(private OtpService $otpService) {}

    /**
     * POST /api/v1/auth/otp/send
     * Envoyer un code OTP par SMS.
     */
    public function send(SendOtpRequest $request)
    {
        $result = $this->otpService->genererEtEnvoyer($request->telephone);

        if (!$result['success']) {
            return $this->error($result['message'], 429);
        }

        return $this->success(null, $result['message']);
    }

    /**
     * POST /api/v1/auth/otp/verify
     * Vérifier le code OTP et retourner un token.
     */
    public function verify(VerifyOtpRequest $request)
    {
        $result = $this->otpService->verifier($request->telephone, $request->code);

        if (!$result['success']) {
            return $this->error($result['message'], 401);
        }

        return $this->success([
            'token'           => $result['token'],
            'user'            => new UserResource($result['user']),
            'profil_complete' => $result['profil_complete'],
        ], 'Connexion réussie.');
    }
}
