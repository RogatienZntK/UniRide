<?php

namespace App\Enums;

enum TypeAnnonce: string
{
    case URGENT    = 'urgent';
    case EVENEMENT = 'evenement';
    case INFO      = 'info';
    case COURS     = 'cours';
    case EXAMEN    = 'examen';
    case RESULTATS = 'resultats';
    case BOURSE    = 'bourse';

    public function label(): string
    {
        return match($this) {
            self::URGENT    => 'Avis Urgent',
            self::EVENEMENT => 'Événement',
            self::INFO      => 'Info',
            self::COURS     => 'Cours annulé',
            self::EXAMEN    => 'Examen',
            self::RESULTATS => 'Résultats',
            self::BOURSE    => 'Bourse',
        };
    }
}
