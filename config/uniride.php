<?php

return [
    'app_name'       => 'UniRide',
    'version'        => '1.0.0',
    'otp_expiry_min' => env('OTP_EXPIRY_MINUTES', 5),
    'otp_length'     => 4,
    'otp_max_attempts'=> 5,
    'otp_rate_limit_min' => 2,
    'prix_min_fcfa'  => 100,
    'prix_max_fcfa'  => 10000,
    'places_max'     => 6,
    'rayon_km'       => env('RAYON_RECHERCHE_KM', 15),
    'photo_max_kb'   => 5120,
    'universites'    => ['UAC', 'UP', 'UNSTIM', 'UAAC'],
    'niveaux'        => ['L1','L2','L3','Master 1','Master 2','Doctorat'],
    'types_vehicule' => ['voiture','moto','autre'],
    'types_annonce'  => ['urgent','evenement','info','cours','examen','resultats','bourse'],
];
