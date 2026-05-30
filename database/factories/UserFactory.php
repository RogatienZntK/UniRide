<?php

namespace Database\Factories;

use App\Models\User;
use Illuminate\Database\Eloquent\Factories\Factory;

class UserFactory extends Factory
{
    protected $model = User::class;

    public function definition(): array
    {
        return [
            'telephone'    => fake()->unique()->e164PhoneNumber(),
            'prenom'       => fake()->firstName(),
            'nom'          => fake()->lastName(),
            'niveau'       => fake()->randomElement(['L1', 'L2', 'L3', 'Master 1', 'Master 2']),
            'filiere'      => fake()->word(),
            'quartier'     => fake()->city(),
            'has_moto'     => fake()->boolean(),
            'profil_public'=> true,
            'otp_verified' => true,
            'profil_complete' => true,
            'is_online'    => true,
        ];
    }
}
