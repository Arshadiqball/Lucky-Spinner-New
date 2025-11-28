<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

class CreatePaymentReport extends Migration
{
    /**
     * Run the migrations.
     *
     * @return void
     */
    public function up()
    {
        Schema::create('payment_report', function (Blueprint $table) {
            $table->id();
            $table->integer('user_id');
            $table->double('current_wallet_amount')->default(0);
            $table->double('redeem_amount')->default(0);
            $table->string('payment_gateway')->nullable();
            $table->string('payment_gateway_account')->nullable();
            $table->string('payment_id')->nullable();            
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
        Schema::dropIfExists('payment_report');
    }
}
