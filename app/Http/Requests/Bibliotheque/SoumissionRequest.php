<?php
// SoumissionRequest.php
namespace App\Http\Requests\Bibliotheque;
use Illuminate\Foundation\Http\FormRequest;

class SoumissionRequest extends FormRequest
{
    public function authorize(): bool { return true; }
    public function rules(): array
    {
        return [
            'titre'      => ['required', 'string', 'max:200'],
            'matiere'    => ['required', 'string', 'max:100'],
            'niveau'     => ['nullable', 'in:L1,L2,L3,Master 1,Master 2,Doctorat'],
            'drive_url'  => ['required', 'url', 'max:500'],
            'faculte_id' => ['nullable', 'exists:facultes,id'],
        ];
    }
}
