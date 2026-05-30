<?php
// app/Enums/StatutTrajet.php
namespace App\Enums;

enum StatutTrajet: string
{
    case ACTIF   = 'actif';
    case COMPLET = 'complet';
    case ANNULE  = 'annule';
    case TERMINE = 'termine';

    public function label(): string
    {
        return match($this) {
            self::ACTIF   => 'Actif',
            self::COMPLET => 'Complet',
            self::ANNULE  => 'Annulé',
            self::TERMINE => 'Terminé',
        };
    }

    public function isBookable(): bool
    {
        return $this === self::ACTIF;
    }
}
