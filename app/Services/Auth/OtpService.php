<?php

namespace App\Services\Auth;

use App\Models\OtpCode;
use App\Models\User;
use Illuminate\Support\Facades\Cache;
use Illuminate\Support\Facades\Log;

class OtpService
{
    private const MAX_ATTEMPTS    = 5;
    private const RATE_LIMIT_MIN  = 2;  // délai entre deux envois
    private const EXPIRY_MINUTES  = 5;

    /**
     * Générer et envoyer un OTP.
     */
    public function genererEtEnvoyer(string $telephone): array
    {
        // Rate limiting : un OTP toutes les 2 min par numéro
        $cacheKey = "otp_sent:{$telephone}";
        if (Cache::has($cacheKey)) {
            $ttl = Cache::get("{$cacheKey}_ttl", self::RATE_LIMIT_MIN * 60);
            return [
                'success' => false,
                'message' => "Veuillez attendre {$ttl} secondes avant de redemander un code.",
            ];
        }

        // Invalider les anciens OTP pour ce numéro
        OtpCode::where('telephone', $telephone)
            ->where('used', false)
            ->update(['used' => true]);

        $code = $this->genererCode();

        OtpCode::create([
            'telephone'  => $telephone,
            'code'       => $code,
            'used'       => false,
            'attempts'   => 0,
            'expires_at' => now()->addMinutes(self::EXPIRY_MINUTES),
        ]);

        // Rate limit : bloquer pendant 2 min
        Cache::put($cacheKey, true, self::RATE_LIMIT_MIN * 60);

        // Envoi SMS (désactivé en dev, log à la place)
        $this->envoyerSms($telephone, $code);

        return ['success' => true, 'message' => 'Code OTP envoyé.'];
    }

    /**
     * Vérifier un OTP soumis.
     */
    public function verifier(string $telephone, string $code): array
    {
        $otp = OtpCode::where('telephone', $telephone)
            ->where('used', false)
            ->latest()
            ->first();

        if (!$otp) {
            return ['success' => false, 'message' => 'Aucun code OTP actif pour ce numéro.'];
        }

        if ($otp->isExpired()) {
            return ['success' => false, 'message' => 'Le code OTP a expiré. Demandez-en un nouveau.'];
        }

        if ($otp->attempts >= self::MAX_ATTEMPTS) {
            return ['success' => false, 'message' => 'Trop de tentatives. Demandez un nouveau code.'];
        }

        if (!$otp->isValid($code)) {
            $otp->incrementAttempts();
            $restants = self::MAX_ATTEMPTS - $otp->fresh()->attempts;
            return [
                'success' => false,
                'message' => "Code incorrect. {$restants} tentative(s) restante(s).",
            ];
        }

        $otp->markUsed();

        // Créer ou retrouver l'utilisateur
        $user = User::firstOrCreate(
            ['telephone' => $telephone],
            ['otp_verified' => true]
        );

        if (!$user->otp_verified) {
            $user->update(['otp_verified' => true]);
        }

        $token = $user->createToken('uniride-app')->plainTextToken;

        return [
            'success'         => true,
            'token'           => $token,
            'user'            => $user,
            'profil_complete' => $user->profil_complete,
        ];
    }

    private function genererCode(): string
    {
        return (string) random_int(1000, 9999);
    }

    private function envoyerSms(string $telephone, string $code): void
    {
        // En production : intégrer un provider SMS (Semaphore, Africa's Talking, etc.)
        // En développement : on log simplement le code
        Log::info("📱 OTP pour {$telephone} : {$code}");

        // Exemple d'intégration Africa's Talking :
        // AfricasTalking::sms()->send([
        //     'to'      => $telephone,
        //     'message' => "Votre code UniRide est : {$code}. Valide 5 min.",
        //     'from'    => config('sms.sender_name'),
        // ]);
    }
}
