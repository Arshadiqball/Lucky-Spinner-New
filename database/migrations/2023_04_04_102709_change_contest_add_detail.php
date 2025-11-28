<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

class ChangeContestAddDetail extends Migration
{
    /**
     * Run the migrations.
     *
     * @return void
     */
    public function up()
    {
        //
        Schema::table('contests', function (Blueprint $table) {
            $table->integer('contest_type')->default(0);
            $table->integer('country_id')->default(0);
            $table->text('location')->nullable();  
            $table->string('latitude')->nullable();  
            $table->string('longitude')->nullable();       
            

        });
    }

    /**
     * Reverse the migrations.
     *
     * @return void
     */
    public function down()
    {
        //
    }
}
