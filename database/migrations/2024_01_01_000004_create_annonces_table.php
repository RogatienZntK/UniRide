<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        Schema::create('annonces', function (Blueprint $table) {
            $table->id();

            // auteur
            $table->foreignId('auteur_id')
                ->constrained('users')
                ->cascadeOnDelete();

            // faculté (corrigé proprement)
            $table->foreignId('faculte_id')
                ->nullable()
                ->constrained('facultes')
                ->nullOnDelete();

            $table->string('titre');
            $table->text('contenu');

            $table->string('type')->default('info');
            $table->string('piece_jointe_url')->nullable();

            $table->boolean('audience_large')->default(true);
            $table->boolean('is_published')->default(true);
            $table->boolean('is_flagged')->default(false);

            $table->unsignedInteger('nb_confirmations')->default(0);
            $table->unsignedInteger('nb_commentaires')->default(0);

            $table->timestamps();
            $table->softDeletes();

            $table->index(['faculte_id', 'type', 'is_published']);
            $table->index(['auteur_id', 'created_at']);
        });

        Schema::create('confirmation_annonces', function (Blueprint $table) {
            $table->id();

            $table->foreignId('annonce_id')
                ->constrained('annonces')
                ->cascadeOnDelete();

            $table->foreignId('user_id')
                ->constrained('users')
                ->cascadeOnDelete();

            $table->timestamps();

            $table->unique(['annonce_id', 'user_id']);
        });

        Schema::create('commentaire_annonces', function (Blueprint $table) {
            $table->id();

            $table->foreignId('annonce_id')
                ->constrained('annonces')
                ->cascadeOnDelete();

            $table->foreignId('user_id')
                ->constrained('users')
                ->cascadeOnDelete();

            $table->text('contenu');

            $table->timestamps();
            $table->softDeletes();

            $table->index(['annonce_id', 'created_at']);
        });

        Schema::create('signalement_annonces', function (Blueprint $table) {
            $table->id();

            $table->foreignId('annonce_id')
                ->constrained('annonces')
                ->cascadeOnDelete();

            $table->foreignId('user_id')
                ->constrained('users')
                ->cascadeOnDelete();

            $table->string('raison');

            $table->timestamps();

            $table->unique(['annonce_id', 'user_id']);
        });
    }

    public function down(): void
    {
        Schema::dropIfExists('signalement_annonces');
        Schema::dropIfExists('commentaire_annonces');
        Schema::dropIfExists('confirmation_annonces');
        Schema::dropIfExists('annonces');
    }
};