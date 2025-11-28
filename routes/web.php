<?php

use Illuminate\Support\Facades\Route;
use App\Http\Controllers\Frontend\FrontendController;
use App\Http\Controllers\Frontend\JobRequestController;
use App\Http\Controllers\Frontend\StaffController;
use App\Http\Controllers\Frontend\ProfileController;
use App\Http\Controllers\HomeController;
use App\Mail\FrontendPasswordResetMail;


/*
|--------------------------------------------------------------------------
| Web Routes
|--------------------------------------------------------------------------
|
| Here is where you can register web routes for your application. These
| routes are loaded by the RouteServiceProvider within a group which
| contains the "web" middleware group. Now create something great!
|
*/
Route::get('/clear', function() {
    Artisan::call('optimize');
   Artisan::call('optimize:clear');
   Artisan::call('cache:clear');
   Artisan::call('config:clear');
   Artisan::call('config:cache');
   Artisan::call('view:clear');
   dd('cleared');
});

Route::get('/', 'App\Http\Controllers\Admin\LoginController@login')->name('admin_login');
//  Route::get('/home', 'App\Http\Controllers\Admin\AdminController@dashboard')->name('home');
Route::post('login', 'App\Http\Controllers\Admin\LoginController@save')->name('login');

Route::get('/contest_detail/{id}', 'App\Http\Controllers\Frontend\FrontendController@contestDetail')->name('contestDetail');

Route::get('/invitation/{code}', 'App\Http\Controllers\Frontend\FrontendController@invitationCode')->name('invitation_code');
Auth::routes();

