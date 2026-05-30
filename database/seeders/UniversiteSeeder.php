<?php

namespace Database\Seeders;

use Illuminate\Database\Seeder;
use App\Models\{Universite, Faculte};

class UniversiteSeeder extends Seeder
{
    public function run(): void
    {
        $uac = Universite::create([
            'nom'   => "Université d'Abomey-Calavi",
            'code'  => 'UAC',
            'ville' => 'Abomey-Calavi',
        ]);

        $facultes = [
            ['nom' => 'Faculté des Sciences Agronomiques',                    'code' => 'FSA'],
            ['nom' => 'Faculté des Sciences et Techniques',                   'code' => 'FAST'],
            ['nom' => 'Faculté des Lettres, Arts et Sciences Humaines',       'code' => 'FLASH'],
            ['nom' => 'Faculté des Sciences Économiques et de Gestion',       'code' => 'FASEG'],
            ['nom' => 'Faculté de Droit et de Sciences Politiques',           'code' => 'FADESP'],
            ['nom' => 'École Polytechnique d\'Abomey-Calavi',                 'code' => 'EPAC'],
            ['nom' => 'École Nationale d\'Économie Appliquée et de Management','code' => 'ENEAM'],
            ['nom' => 'Institut National de Jeunesse, d\'EP et du Sport',     'code' => 'INJEPS'],
            ['nom' => 'Institut de Mathématiques et de Sciences Physiques',   'code' => 'IMSP'],
        ];

        foreach ($facultes as $faculte) {
            Faculte::create(array_merge($faculte, ['universite_id' => $uac->id]));
        }

        // Université de Parakou
        $up = Universite::create([
            'nom'   => 'Université de Parakou',
            'code'  => 'UP',
            'ville' => 'Parakou',
        ]);

        Faculte::create(['nom' => 'Faculté de Médecine', 'code' => 'FM-UP', 'universite_id' => $up->id]);
        Faculte::create(['nom' => 'Faculté des Sciences Économiques', 'code' => 'FSEA-UP', 'universite_id' => $up->id]);
    }
}
