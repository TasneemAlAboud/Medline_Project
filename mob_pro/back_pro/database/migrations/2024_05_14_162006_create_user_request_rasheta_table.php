<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    /**
     * Run the migrations.
     */
    public function up(): void
    {
        Schema::create('user_request_rasheta', function (Blueprint $table) {
            $table->id();
            $table->string('image_rasheta');
            $table->foreignId('id_user')
            ->constrained('users')
            ->cascadeOnDelete()
            ->cascadeOnUpdate();
            
            $table->foreignId('bill_user_id')
            ->constrained('bill_user')
            ->cascadeOnDelete()
            ->cascadeOnUpdate();


            $table->foreignId('id_pharma')
            ->constrained('pharmacy')
            ->cascadeOnDelete()
            ->cascadeOnUpdate();
            

            $table->timestamps();
        });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::dropIfExists('user_request_rasheta');
    }
};
