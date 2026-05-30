<?php
// StoreCommentaireRequest.php
namespace App\Http\Requests\Annonces;
use Illuminate\Foundation\Http\FormRequest;

class StoreCommentaireRequest extends FormRequest
{
    public function authorize(): bool { return true; }
    public function rules(): array
    {
        return ['contenu' => ['required', 'string', 'min:2', 'max:1000']];
    }
}
