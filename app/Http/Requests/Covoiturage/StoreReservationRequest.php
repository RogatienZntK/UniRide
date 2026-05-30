<?php
// StoreReservationRequest.php
namespace App\Http\Requests\Covoiturage;
use Illuminate\Foundation\Http\FormRequest;

class StoreReservationRequest extends FormRequest
{
    public function authorize(): bool { return true; }
    public function rules(): array
    {
        return [
            'trajet_id'        => ['required', 'exists:trajets,id'],
            'places_reservees' => ['nullable', 'integer', 'min:1', 'max:4'],
        ];
    }
}
