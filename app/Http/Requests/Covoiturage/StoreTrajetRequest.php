<?php

namespace App\Http\Requests\Covoiturage;

use Illuminate\Foundation\Http\FormRequest;

class StoreTrajetRequest extends FormRequest
{
    public function authorize(): bool { return true; }

    public function rules(): array
    {
        return [
            'point_depart'          => ['required', 'string', 'max:200'],
            'depart_lat'            => ['nullable', 'numeric', 'between:-90,90'],
            'depart_lng'            => ['nullable', 'numeric', 'between:-180,180'],
            'destination'           => ['required', 'string', 'max:200'],
            'dest_lat'              => ['nullable', 'numeric', 'between:-90,90'],
            'dest_lng'              => ['nullable', 'numeric', 'between:-180,180'],
            'date_depart'           => ['required', 'date', 'after:now'],
            'heure_arrivee_estimee' => ['nullable', 'date_format:H:i'],
            'places_totales'        => ['required', 'integer', 'min:1', 'max:6'],
            'prix_fcfa'             => ['required', 'integer', 'min:100', 'max:10000'],
            'type_vehicule'         => ['required', 'in:voiture,moto,autre'],
            'description_vehicule'  => ['nullable', 'string', 'max:200'],
            'recurrent'             => ['nullable', 'boolean'],
            'jours_recurrence'      => ['nullable', 'array'],
            'jours_recurrence.*'    => ['in:Lun,Mar,Mer,Jeu,Ven,Sam,Dim'],
        ];
    }

    public function messages(): array
    {
        return [
            'date_depart.after' => 'La date de départ doit être dans le futur.',
            'prix_fcfa.min'     => 'Le prix minimum est de 100 FCFA.',
            'places_totales.max'=> 'Maximum 6 places disponibles.',
        ];
    }
}
