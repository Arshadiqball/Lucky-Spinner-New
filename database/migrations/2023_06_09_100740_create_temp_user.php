<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

class CreateTempUser extends Migration
{
    /**
     * Run the migrations.
     *
     * @return void
     */
    public function up()
    {
        Schema::create('temp_user', function (Blueprint $table) {
            $table->id();
            $table->string('name')->nullable();
            $table->string('first_name')->nullable();
            $table->string('last_name')->nullable();
            $table->string('email');
            $table->string('user_email')->nullable();
            $table->string('dial_code')->nullable();
            $table->string('phone_number')->nullable();
            $table->text('device_type')->nullable();
            $table->text('fcm_token')->nullable();
            $table->integer('country_id')->default(0);
            $table->integer('city_id')->default(0);
            $table->text('image')->nullable();
            $table->text('password')->nullable();
            $table->integer('phone_otp')->default(0);
            $table->text('referal_code')->nullable();            
            $table->text('invitation_code')->nullable();
            $table->timestamps();
        });
    }

    /**
     * Reverse the migrations.
     *
     * @return void
     */
    public function down()
    {
        Schema::dropIfExists('temp_user');
    }
}
