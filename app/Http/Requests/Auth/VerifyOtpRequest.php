<?php

namespace App\Http\Requests\Auth;

use Illuminate\Foundation\Http\FormRequest;

class VerifyOtpRequest extends FormRequest
{
    public function authorize(): bool { return true; }

    public function rules(): array
    {
        return [
            'telephone' => ['required', 'string', 'regex:/^\+?[0-9]{8,15}$/'],
            'code'      => ['required', 'string', 'digits:4'],
        ];
    }

    public function messages(): array
    {
        return [
            'code.required' => 'Le code OTP est obligatoire.',
            'code.digits'   => 'Le code OTP doit contenir exactement 4 chiffres.',
        ];
    }
}
