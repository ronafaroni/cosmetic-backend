<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration {
    /**
     * Run the migrations.
     */
    public function up(): void
    {
        Schema::create('cosmetics', function (Blueprint $table) {
            $table->id();

            $table->string('slug');
            $table->string('name');
            $table->string('thumbnail'); // 255 characters
            $table->text('about'); // Panjang teks nya tidak terbatas
            $table->unsignedBigInteger('stock'); // Angkanya tidak bisa negatif
            $table->unsignedBigInteger('price'); // Angkanya tidak bisa negatif
            $table->boolean('is_popular');
            $table->foreignId('category_id')->constrained()->cascadeOnDelete();
            $table->foreignId('brand_id')->constrained()->cascadeOnDelete();
            $table->softDeletes();

            $table->timestamps();
        });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::dropIfExists('cosmetics');
    }
};
