<?php

namespace Database\Seeders;

use Illuminate\Database\Seeder;
use App\Models\{User, Faculte, Universite};

class UserSeeder extends Seeder
{
    public function run(): void
    {
        $uac     = Universite::where('code', 'UAC')->first();
        $faseg   = Faculte::where('code', 'FASEG')->first();
        $epac    = Faculte::where('code', 'EPAC')->first();
        $flash   = Faculte::where('code', 'FLASH')->first();
        $fsa     = Faculte::where('code', 'FSA')->first();

        // Admin
        User::create([
            'telephone'       => '+22901000000',
            'prenom'          => 'Admin',
            'nom'             => 'UniRide',
            'universite_id'   => $uac->id,
            'faculte_id'      => $faseg->id,
            'niveau'          => 'Master 2',
            'filiere'         => 'Informatique',
            'quartier'        => 'Abomey-Calavi',
            'has_moto'        => false,
            'otp_verified'    => true,
            'profil_complete' => true,
            'is_admin'        => true,
            'is_delegue'      => true,
            'profil_public'   => true,
            'note_moyenne'    => 4.9,
        ]);

        // Étudiants de test
        $etudiants = [
            ['prenom' => 'Koffi',    'nom' => 'Mensah',    'tel' => '+22901000001', 'fac' => $fsa,   'niv' => 'Master 1', 'fil' => 'Agronomie',   'q' => 'Calavi Kpota', 'moto' => false, 'delegue' => true,  'lat' => 6.4280, 'lng' => 2.3350],
            ['prenom' => 'Amina',    'nom' => 'Soglo',     'tel' => '+22901000002', 'fac' => $flash, 'niv' => 'Master 1', 'fil' => 'Lettres',     'q' => 'Fidjrossè',   'moto' => true,  'delegue' => false, 'lat' => 6.3803, 'lng' => 2.3885],
            ['prenom' => 'Sènami',   'nom' => 'Akodé',     'tel' => '+22901000003', 'fac' => $epac,  'niv' => 'Master 2', 'fil' => 'Génie Civil', 'q' => 'Zogbadjè',   'moto' => true,  'delegue' => true,  'lat' => 6.3615, 'lng' => 2.3795],
            ['prenom' => 'Ablawa',   'nom' => 'Hounkpatin','tel' => '+22901000004', 'fac' => $fsa,   'niv' => 'L3',       'fil' => 'Biochimie',   'q' => 'Godomey',     'moto' => false, 'delegue' => false, 'lat' => 6.4000, 'lng' => 2.3500],
            ['prenom' => 'Marius',   'nom' => 'Tossou',    'tel' => '+22901000005', 'fac' => $faseg, 'niv' => 'L2',       'fil' => 'Économie',    'q' => 'Godomey',     'moto' => false, 'delegue' => false, 'lat' => 6.4100, 'lng' => 2.3400],
            ['prenom' => 'Rachida',  'nom' => 'Alabi',     'tel' => '+22901000006', 'fac' => $epac,  'niv' => 'L3',       'fil' => 'Génie Info',  'q' => 'Akpakpa',     'moto' => true,  'delegue' => false, 'lat' => 6.3680, 'lng' => 2.4320],
            ['prenom' => 'Mawuena',  'nom' => 'Dossou',    'tel' => '+22901000007', 'fac' => $flash, 'niv' => 'Master 1', 'fil' => 'Sociologie',  'q' => 'Cadjehoun',   'moto' => false, 'delegue' => true,  'lat' => 6.3650, 'lng' => 2.4000],
        ];

        foreach ($etudiants as $e) {
            User::create([
                'telephone'                => $e['tel'],
                'prenom'                   => $e['prenom'],
                'nom'                      => $e['nom'],
                'universite_id'            => $uac->id,
                'faculte_id'               => $e['fac']->id,
                'niveau'                   => $e['niv'],
                'filiere'                  => $e['fil'],
                'quartier'                 => $e['q'],
                'has_moto'                 => $e['moto'],
                'otp_verified'             => true,
                'profil_complete'          => true,
                'is_delegue'               => $e['delegue'],
                'profil_public'            => true,
                'localisation_temps_reel'  => true,
                'is_online'                => true,
                'latitude'                 => $e['lat'],
                'longitude'                => $e['lng'],
                'note_moyenne'             => round(rand(38, 50) / 10, 1),
                'nombre_evaluations'       => rand(3, 25),
            ]);
        }
    }
}
