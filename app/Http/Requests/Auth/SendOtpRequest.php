<?php
// SendOtpRequest.php
namespace App\Http\Requests\Auth;
use Illuminate\Foundation\Http\FormRequest;

class SendOtpRequest extends FormRequest
{
    public function authorize(): bool { return true; }

    public function rules(): array
    {
        return [
            'telephone' => ['required', 'string', 'regex:/^\+?[0-9]{8,15}$/'],
        ];
    }

    public function messages(): array
    {
        return [
            'telephone.required' => 'Le numéro de téléphone est obligatoire.',
            'telephone.regex'    => 'Format de numéro invalide. Ex: +22901000000',
        ];
    }
}
