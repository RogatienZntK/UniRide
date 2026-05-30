<?php

namespace App\Http\Requests\Covoiturage;

use Illuminate\Foundation\Http\FormRequest;

class StoreEvaluationRequest extends FormRequest
{
    public function authorize(): bool { return true; }

    public function rules(): array
    {
        return [
            'reservation_id' => ['required', 'exists:reservations,id'],
            'note'           => ['required', 'integer', 'min:1', 'max:5'],
            'commentaire'    => ['nullable', 'string', 'max:500'],
        ];
    }
}
