<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        Schema::create('universites', function (Blueprint $table) {
            $table->id();
            $table->string('nom');
            $table->string('code')->unique();
            $table->string('ville')->nullable();
            $table->timestamps();
        });

        Schema::create('users', function (Blueprint $table) {
            $table->id();
            $table->string('telephone', 20)->unique();
            $table->string('prenom')->nullable();
            $table->string('nom')->nullable();
            $table->string('photo_url')->nullable();

            $table->foreignId('universite_id')->nullable()->constrained()->nullOnDelete();
            $table->foreignId('faculte_id')->nullable()->constrained()->nullOnDelete();

            $table->string('niveau')->nullable();
            $table->string('filiere')->nullable();
            $table->string('quartier')->nullable();

            $table->boolean('has_moto')->default(false);
            $table->text('bio')->nullable();
            $table->decimal('latitude', 10, 7)->nullable();
            $table->decimal('longitude', 10, 7)->nullable();

            $table->boolean('is_online')->default(false);
            $table->boolean('profil_public')->default(false);
            $table->boolean('localisation_temps_reel')->default(false);

            $table->boolean('is_delegue')->default(false);
            $table->boolean('is_admin')->default(false);
            $table->boolean('profil_complete')->default(false);
            $table->boolean('otp_verified')->default(false);

            $table->decimal('note_moyenne', 4, 2)->default(0);
            $table->unsignedInteger('nombre_evaluations')->default(0);
            $table->unsignedInteger('nombre_trajets')->default(0);

            $table->string('fcm_token')->nullable();
            $table->timestamp('last_seen_at')->nullable();

            $table->timestamps();
            $table->softDeletes();

            $table->index(['telephone', 'otp_verified']);
            $table->index(['universite_id', 'faculte_id']);
            $table->index(['is_admin', 'is_delegue']);
        });

        Schema::create('password_reset_tokens', function (Blueprint $table) {
            $table->string('email')->primary();
            $table->string('token');
            $table->timestamp('created_at')->nullable();
        });

        Schema::create('sessions', function (Blueprint $table) {
            $table->string('id')->primary();
            $table->foreignId('user_id')->nullable()->index();
            $table->string('ip_address', 45)->nullable();
            $table->text('user_agent')->nullable();
            $table->longText('payload');
            $table->integer('last_activity')->index();
        });
    }

    public function down(): void
    {
        Schema::dropIfExists('sessions');
        Schema::dropIfExists('password_reset_tokens');
        Schema::dropIfExists('users');
        Schema::dropIfExists('universites');
    }
};
