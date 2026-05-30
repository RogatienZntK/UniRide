<?php

namespace Database\Seeders;

use Illuminate\Database\Seeder;
use App\Models\{Annonce, User, Faculte};

class AnnonceSeeder extends Seeder
{
    public function run(): void
    {
        $delegue = User::where('is_delegue', true)->first();
        $faseg   = Faculte::where('code', 'FASEG')->first();
        $epac    = Faculte::where('code', 'EPAC')->first();
        $flash   = Faculte::where('code', 'FLASH')->first();

        $annonces = [
            [
                'auteur_id'    => $delegue->id,
                'faculte_id'   => $faseg->id,
                'titre'        => 'Report de l\'examen de Macroéconomie L2',
                'contenu'      => 'Report de l\'examen de Macroéconomie L2 pour le Lundi 15 Mai à 08h00. Salle A12. Pensez à apporter vos documents.',
                'type'         => 'urgent',
                'audience_large'=> true,
                'nb_confirmations' => 42,
            ],
            [
                'auteur_id'    => $delegue->id,
                'faculte_id'   => $epac->id,
                'titre'        => 'Conférence Numérique à l\'EPAC',
                'contenu'      => 'Rejoignez-nous demain pour une conférence sur le numérique et l\'intelligence artificielle dans nos cursus. Amphi 200 places.',
                'type'         => 'evenement',
                'audience_large'=> true,
                'nb_confirmations' => 56,
            ],
            [
                'auteur_id'    => $delegue->id,
                'faculte_id'   => $faseg->id,
                'titre'        => 'Reprise des cours d\'Économétrie',
                'contenu'      => 'La séance de rattrapage initialement prévue pour demain à 8h est confirmée dans l\'amphi Idriss Déby. Pensez à apporter vos supports de cours.',
                'type'         => 'cours',
                'audience_large'=> false,
                'nb_confirmations' => 38,
            ],
            [
                'auteur_id'    => $delegue->id,
                'faculte_id'   => $faseg->id,
                'titre'        => 'Avis de Grève - Transport Universitaire',
                'contenu'      => 'Attention, le service de bus universitaire sera perturbé ce jeudi 24 octobre en raison d\'un mouvement d\'humeur. Prévoyez des covoiturages via UniRide.',
                'type'         => 'urgent',
                'audience_large'=> true,
                'nb_confirmations' => 128,
            ],
            [
                'auteur_id'    => $delegue->id,
                'faculte_id'   => $flash->id,
                'titre'        => 'Résultats Licence 3 - Session Normale',
                'contenu'      => 'Les résultats de la session normale de Licence 3 sont disponibles sur le tableau d\'affichage du secrétariat FLASH. RDV lundi 08h00.',
                'type'         => 'resultats',
                'audience_large'=> false,
                'nb_confirmations' => 85,
            ],
            [
                'auteur_id'    => $delegue->id,
                'faculte_id'   => $faseg->id,
                'titre'        => 'Bourse MESRS 2024 - Dossiers',
                'contenu'      => 'Les étudiants boursiers sont priés de déposer leurs dossiers de renouvellement au secrétariat avant le 30 novembre. Pièces requises : carte étudiant, relevé de notes.',
                'type'         => 'bourse',
                'audience_large'=> true,
                'nb_confirmations' => 200,
            ],
        ];

        foreach ($annonces as $data) {
            Annonce::create(array_merge($data, ['is_published' => true]));
        }
    }
}
