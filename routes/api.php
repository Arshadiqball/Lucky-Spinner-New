<?php
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Route;
use App\Http\Controllers;

/*
|--------------------------------------------------------------------------
| API Routes
|--------------------------------------------------------------------------
|
| Here is where you can register API routes for your application. These
| routes are loaded by the RouteServiceProvider within a group which
| is assigned the "api" middleware group. Enjoy building your API!
|
*/



    Route::prefix('v1/auth')->group(function () {
        Route::post('login', [App\Http\Controllers\Api\V1\AuthController::class,'login']);
        Route::post('signup', [App\Http\Controllers\Api\V1\AuthController::class,'signup']);
        Route::post('social_login', [App\Http\Controllers\Api\V1\AuthController::class,'socialLogin']);
        Route::get('skip_login', [App\Http\Controllers\Api\V1\AuthController::class,'skip_login']);
        Route::post('password/forget_request', [App\Http\Controllers\Api\V1\PasswordResetController::class,'forgetRequest']);
        Route::post('password/verify_otp', [App\Http\Controllers\Api\V1\PasswordResetController::class,'verifyOtp']);
        Route::post('password/confirm_reset', [App\Http\Controllers\Api\V1\PasswordResetController::class,'confirmReset']);
        Route::post('password/resend_code', [App\Http\Controllers\Api\V1\PasswordResetController::class,'resendCode']);

        Route::post('social_medialogin', [App\Http\Controllers\Api\V1\AuthController::class,'socialmediaLogin']);
        Route::post('add_phone', [App\Http\Controllers\Api\V1\AuthController::class,'addPhone']);
        Route::post('verify_code_phone', [App\Http\Controllers\Api\V1\AuthController::class,'verifySocialCodePhone']);

       
        Route::middleware('auth:api')->group(function () {
            // Route::get('logout', [App\Http\Controllers\Api\V1\AuthController::class,'logout']);
          //  Route::get('user', [App\Http\Controllers\Api\V1\AuthController::class,'user']);
        });

    Route::group(['middleware'=>['AppUserCheck']],function(){
        Route::post('update_profile', [App\Http\Controllers\Api\V1\UserController::class,'update_profile']);
        Route::post('user', [App\Http\Controllers\Api\V1\UserController::class,'user']);
        Route::post('change_phone', [App\Http\Controllers\Api\V1\UserController::class,'change_phone']);
        Route::post('confirm_code_phone', [App\Http\Controllers\Api\V1\UserController::class,'confirmCodePhone']);
        Route::post('resend_code_phone',  [App\Http\Controllers\Api\V1\UserController::class,'resendCodePhone']);
        Route::post('change_password', [App\Http\Controllers\Api\V1\UserController::class,'change_password']);
        Route::post('logout', [App\Http\Controllers\Api\V1\AuthController::class,'logout']);
    });


    Route::post('resend_code',  [App\Http\Controllers\Api\V1\AuthController::class,'resendCode']);
    Route::post('confirm_code', [App\Http\Controllers\Api\V1\AuthController::class,'confirmCode']);  
    Route::post('verify_otp_phone', [App\Http\Controllers\Api\V1\AuthController::class,'verify_otp_phone']);
});
   

Route::namespace('App\Http\Controllers\Api\v1')->prefix("v1")->name("api.v1.")->group(function(){
    
     Route::post('payment_methods', [App\Http\Controllers\Api\V1\HomeController::class,'payment_methods']);

    Route::post('contests', [App\Http\Controllers\Api\V1\ContestController::class,'list']);
    Route::post('contest_details', [App\Http\Controllers\Api\V1\ContestController::class,'contest_details']);    
    Route::get('cms/{type}', [App\Http\Controllers\Api\V1\HomeController::class,'cms']);
    Route::post('submit_contact', [App\Http\Controllers\Api\V1\HomeController::class,'submit_contact']);;
    Route::get('country_list', [App\Http\Controllers\Api\V1\HomeController::class,'country_list']);
    Route::post('city_list', [App\Http\Controllers\Api\V1\HomeController::class,'city_list']);
    Route::post('notification_list', [App\Http\Controllers\Api\V1\HomeController::class,'notification_list']);
    Route::post("init_crypto_payment",[App\Http\Controllers\Api\V1\PaymentController::class,'init_crypto_payment']); 
    Route::post('cms_page/get', [App\Http\Controllers\Api\V1\HomeController::class,'cms_page']);   

    Route::group(['middleware'=>['AppUserCheck']],function(){
        Route::post('join_contest', [App\Http\Controllers\Api\V1\HomeController::class,'joinContest']);
        Route::post('submit_result', [App\Http\Controllers\Api\V1\HomeController::class,'submit_result']);
        Route::post('correct_ur_answer', [App\Http\Controllers\Api\V1\ContestController::class,'correct_ur_answer']);
        Route::post('contest_history', [App\Http\Controllers\Api\V1\ContestController::class,'contest_history']);
        Route::post('join_to_live', [App\Http\Controllers\Api\V1\ContestController::class,'joinToLive']);

        Route::post('get_points', [App\Http\Controllers\Api\V1\ContestController::class,'getPoints']);

        Route::post('earn_point', [App\Http\Controllers\Api\V1\ContestController::class,'earn_point']);
        Route::post('redeem_amount', [App\Http\Controllers\Api\V1\UserController::class,'redeem_amount']);

        Route::post('enable_wrong_selection', [App\Http\Controllers\Api\V1\UserController::class,'enableWrongSelection']);
        Route::post('eligle_for_wrong_selection_correction', [App\Http\Controllers\Api\V1\ContestController::class,'eligleForWrongSelectionCorrection']);

        Route::post('contest_live_details', [App\Http\Controllers\Api\V1\ContestController::class,'ContestLiveDetails']);


        
    });
});


Route::middleware('auth:sanctum')->get('/user', function (Request $request) {
    return $request->user();
});
