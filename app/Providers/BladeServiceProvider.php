<?php

namespace App\Providers;

use Illuminate\Support\ServiceProvider;
use Blade;
class BladeServiceProvider extends ServiceProvider
{
    /**
     * Register services.
     *
     * @return void
     */
    public function register()
    {
        //
    }

    /**
     * Bootstrap services.
     *
     * @return void
     */
    public function boot()
    {
        Blade::directive('money', function ($money) {
            // $money=  number_format($money, 2); 
            return $money.trans('messages.aed');
        });
        Blade::directive('money_day', function ($money) {
            // $money=  number_format($money, 2); 
            return $money.trans('messages.aed_day');
        });
    }
}
