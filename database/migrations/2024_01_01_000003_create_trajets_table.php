<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        Schema::create('trajets', function (Blueprint $table) {
            $table->id();
            $table->foreignId('conducteur_id')->constrained('users')->cascadeOnDelete();
            $table->string('point_depart');
            $table->decimal('depart_lat', 10, 7)->nullable();
            $table->decimal('depart_lng', 10, 7)->nullable();
            $table->string('destination');
            $table->decimal('dest_lat', 10, 7)->nullable();
            $table->decimal('dest_lng', 10, 7)->nullable();
            $table->dateTime('date_depart');
            $table->time('heure_arrivee_estimee')->nullable();
            $table->integer('places_totales');
            $table->integer('places_disponibles');
            $table->integer('prix_fcfa');
            $table->string('type_vehicule')->default('voiture');
            $table->string('description_vehicule')->nullable();
            $table->string('statut')->default('actif');
            $table->boolean('recurrent')->default(false);
            $table->json('jours_recurrence')->nullable();
            $table->timestamps();
            $table->softDeletes();

            $table->index(['statut', 'date_depart']);
            $table->index(['conducteur_id', 'statut']);
            $table->index(['depart_lat', 'depart_lng']);
        });

        Schema::create('reservations', function (Blueprint $table) {
            $table->id();
            $table->foreignId('trajet_id')->constrained()->cascadeOnDelete();
            $table->foreignId('passager_id')->constrained('users')->cascadeOnDelete();
            $table->string('statut')->default('en_attente');
            $table->integer('places_reservees')->default(1);
            $table->integer('montant_fcfa');
            $table->string('mode_paiement')->default('cash');
            $table->timestamp('confirme_at')->nullable();
            $table->timestamp('annule_at')->nullable();
            $table->text('raison_annulation')->nullable();
            $table->timestamps();

            $table->unique(['trajet_id', 'passager_id']);
            $table->index(['passager_id', 'statut']);
            $table->index(['trajet_id', 'statut']);
        });

        Schema::create('demande_trajets', function (Blueprint $table) {
            $table->id();
            $table->foreignId('user_id')->constrained()->cascadeOnDelete();
            $table->string('point_depart');
            $table->string('destination');
            $table->time('heure_preferee')->nullable();
            $table->integer('flexibilite_minutes')->default(15);
            $table->json('jours')->nullable();
            $table->boolean('active')->default(true);
            $table->timestamps();

            $table->index(['user_id', 'active']);
        });

        Schema::create('evaluations', function (Blueprint $table) {
            $table->id();
            $table->foreignId('reservation_id')->constrained()->cascadeOnDelete();
            $table->foreignId('evaluateur_id')->constrained('users')->cascadeOnDelete();
            $table->foreignId('evalue_id')->constrained('users')->cascadeOnDelete();
            $table->unsignedTinyInteger('note');
            $table->text('commentaire')->nullable();
            $table->timestamps();

            $table->unique(['reservation_id', 'evaluateur_id']);
            $table->index(['evalue_id']);
        });
    }

    public function down(): void
    {
        Schema::dropIfExists('evaluations');
        Schema::dropIfExists('demande_trajets');
        Schema::dropIfExists('reservations');
        Schema::dropIfExists('trajets');
    }
};
