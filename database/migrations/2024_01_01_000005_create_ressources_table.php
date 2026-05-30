<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        Schema::create('ressources', function (Blueprint $table) {
            $table->id();
            $table->foreignId('soumis_par')->nullable()->constrained('users')->nullOnDelete();
            $table->foreignId('faculte_id')->nullable()->constrained()->nullOnDelete();
            $table->string('titre');
            $table->string('matiere');
            $table->string('niveau')->nullable();
            $table->string('drive_url');
            $table->string('type_fichier')->default('pdf'); // pdf, zip, mp4, etc.
            $table->json('tags')->nullable();
            $table->string('description')->nullable();
            $table->boolean('validated')->default(false);
            $table->unsignedInteger('nb_telechargements')->default(0);
            $table->timestamps();
            $table->softDeletes();

            $table->index(['faculte_id', 'matiere', 'validated']);
            $table->index(['niveau', 'validated']);
        });

        Schema::create('soumission_ressources', function (Blueprint $table) {
            $table->id();
            $table->foreignId('user_id')->constrained()->cascadeOnDelete();
            $table->foreignId('faculte_id')->nullable()->constrained()->nullOnDelete();
            $table->string('titre');
            $table->string('matiere');
            $table->string('niveau')->nullable();
            $table->string('drive_url');
            $table->string('statut')->default('en_attente'); // en_attente, approuvee, rejetee
            $table->text('commentaire_admin')->nullable();
            $table->timestamps();

            $table->index(['statut', 'created_at']);
        });

        Schema::create('notifications', function (Blueprint $table) {
            $table->id();
            $table->foreignId('user_id')->constrained()->cascadeOnDelete();
            $table->string('titre');
            $table->text('corps');
            $table->string('type'); // trajet, reservation, annonce, evaluation
            $table->json('data')->nullable();
            $table->boolean('lu')->default(false);
            $table->timestamp('lu_at')->nullable();
            $table->timestamps();

            $table->index(['user_id', 'lu', 'created_at']);
        });
    }

    public function down(): void
    {
        Schema::dropIfExists('notifications');
        Schema::dropIfExists('soumission_ressources');
        Schema::dropIfExists('ressources');
    }
};
