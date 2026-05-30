<?php

namespace Database\Seeders;

use Illuminate\Database\Seeder;
use App\Models\{Ressource, User, Faculte};

class RessourceSeeder extends Seeder
{
    public function run(): void
    {
        $admin = User::where('is_admin', true)->first();
        $fsa   = Faculte::where('code', 'FSA')->first();
        $epac  = Faculte::where('code', 'EPAC')->first();
        $flash = Faculte::where('code', 'FLASH')->first();
        $faseg = Faculte::where('code', 'FASEG')->first();

        $ressources = [
            ['faculte_id' => $fsa->id,   'titre' => 'Résistance des Matériaux',    'matiere' => 'Génie Civil',   'niveau' => 'L3',       'type_fichier' => 'pdf', 'tags' => ['#Structure','#Calcul'],  'drive_url' => 'https://drive.google.com/file/d/example1'],
            ['faculte_id' => $fsa->id,   'titre' => 'Annales Examens 2022',         'matiere' => 'Génie Civil',   'niveau' => 'L3',       'type_fichier' => 'zip', 'tags' => ['#Archives'],              'drive_url' => 'https://drive.google.com/file/d/example2'],
            ['faculte_id' => $fsa->id,   'titre' => 'Hydraulique Générale',         'matiere' => 'Hydraulique',   'niveau' => 'L3',       'type_fichier' => 'mp4', 'tags' => ['#Vidéo','#Eau'],          'drive_url' => 'https://drive.google.com/file/d/example3'],
            ['faculte_id' => $epac->id,  'titre' => 'Électronique Générale L1',     'matiere' => 'Électronique',  'niveau' => 'L1',       'type_fichier' => 'pdf', 'tags' => ['#Circuits'],              'drive_url' => 'https://drive.google.com/file/d/example4'],
            ['faculte_id' => $epac->id,  'titre' => 'Mathématiques pour Ingénieurs','matiere' => 'Mathématiques', 'niveau' => 'L1',       'type_fichier' => 'pdf', 'tags' => ['#Maths','#Analyse'],      'drive_url' => 'https://drive.google.com/file/d/example5'],
            ['faculte_id' => $faseg->id, 'titre' => 'Macroéconomie - Cours Complet','matiere' => 'Macroéconomie', 'niveau' => 'L2',       'type_fichier' => 'pdf', 'tags' => ['#Économie'],              'drive_url' => 'https://drive.google.com/file/d/example6'],
            ['faculte_id' => $faseg->id, 'titre' => 'Statistiques Appliquées',      'matiere' => 'Statistiques',  'niveau' => 'L2',       'type_fichier' => 'pdf', 'tags' => ['#Stats','#Calcul'],       'drive_url' => 'https://drive.google.com/file/d/example7'],
            ['faculte_id' => $faseg->id, 'titre' => 'Droit des Affaires',           'matiere' => 'Droit',         'niveau' => 'L2',       'type_fichier' => 'pdf', 'tags' => ['#Droit'],                 'drive_url' => 'https://drive.google.com/file/d/example8'],
            ['faculte_id' => $flash->id, 'titre' => 'Histoire Contemporaine',       'matiere' => 'Histoire',      'niveau' => 'L3',       'type_fichier' => 'pdf', 'tags' => ['#Histoire'],              'drive_url' => 'https://drive.google.com/file/d/example9'],
            ['faculte_id' => $flash->id, 'titre' => 'Linguistique Générale',        'matiere' => 'Linguistique',  'niveau' => 'Master 1', 'type_fichier' => 'pdf', 'tags' => ['#Langue','#Linguistique'],'drive_url' => 'https://drive.google.com/file/d/example10'],
        ];

        foreach ($ressources as $r) {
            Ressource::create(array_merge($r, [
                'soumis_par'         => $admin->id,
                'validated'          => true,
                'nb_telechargements' => rand(10, 300),
            ]));
        }
    }
}
