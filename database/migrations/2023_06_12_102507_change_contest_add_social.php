<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

class ChangeContestAddSocial extends Migration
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
            $table->text('instagram_link')->nullable();
            $table->text('instagram_icon')->nullable(); 
            $table->text('twitter_link')->nullable();
            $table->text('twitter_icon')->nullable();
            $table->text('youtube_link')->nullable();
            $table->text('youtube_icon')->nullable();
            $table->text('facebook_link')->nullable();
            $table->text('facebook_icon')->nullable();
            $table->text('website_link')->nullable();
            $table->text('website_icon')->nullable();    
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
