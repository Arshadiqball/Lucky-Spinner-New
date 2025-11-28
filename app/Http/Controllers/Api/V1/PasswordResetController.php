<?php

namespace App\Http\Controllers\Api\V1;

use App\Notifications\EmailVerificationNotification;
use Illuminate\Http\Request;
use App\Models\Users;
use Validator;
use App\Models\PasswordReset;
use App\Notifications\PasswordResetRequest;
use Illuminate\Support\Str;
use App\Http\Controllers\OTPVerificationController;

use Hash;

class PasswordResetController extends Controller
{
    public function forgetRequest(Request $request)
    {

        $status = "0";
        $message = "";
        $o_data = [];
        $errors = [];
        $validator = Validator::make($request->all(), [    
            'email'      => 'required|email',             
            
        ],[          
            'email.required'=>trans('custom.email_required'),           

        ]);
        if ($validator->fails()) {
            $message = "Validation error occured";
            $msg = setValidationMesages($validator);
            $message = $msg['message'];
            $errors = $msg['errors'];
        } else {
            $user = Users::where('email', $request->email)->first();
            if (!$user) {               
                $message = trans('custom.user_not_found'); 
            } else {                
                $user->phone_otp = generate_otp();
                $user->password_reset_code =  generateRandomString(20);
                $user->save();
                $name = $user->name;
                $otp = $user->phone_otp;
                $msg = view('email_templates.registration_otp', compact('otp', 'name'));
                send_email($request->email,'Password reset otp',$msg);
                $o_data['user_id'] = $user->id; 
                $o_data['password_reset_code'] = $user->password_reset_code; 
                $message = trans('custom.password_reset_code_sent'); 
                $status     = "1";
                
            }
        }

       
        
        return response()->json(['status' => $status, 'message' => $message, 'errors' => (object)[], 'oData' => (object)$o_data, 'accessToken' => ""]);
    }

    public function verifyOtp(Request $request)
    {
        $status = "0";
        $message = "";
        $o_data = [];
        $errors = [];
        $validator = Validator::make($request->all(), [
            'user_id'         => 'required',
            'otp'       => 'required',
        ]);


        if ($validator->fails()) {
            $message = "Validation error occured";
            $msg = setValidationMesages($validator);
            $message = $msg['message'];
            $errors = $msg['errors'];
        } else { 
            $user = Users::where(['id'=>$request->user_id])->first();
            if ($user != null) {
                if( $user->phone_otp!= $request->otp){
                    $message = trans('custom.incorrect_otp');
                } else {
                    $status = "1";
                    $message  = "success";
                }                    
                
            } else {
                $message  = trans('custom.user_not_found');                   
            }
        }
        return response()->json(['status' => $status, 'message' => $message, 'errors' => (object)[], 'oData' => (object)$o_data, 'accessToken' => ""]);

    }    

    public function confirmReset(Request $request)
    {
        $status = "0";
        $message = "";
        $o_data = [];
        $errors = [];
        $validator = Validator::make($request->all(), [
            'password'        =>'required|string|min:8|confirmed',
            'user_id'         => 'required',
            'phone_otp'       => 'required',
            'password_reset_code'=>'required'
        ]);


        if ($validator->fails()) {
            $message = "Validation error occured";
            $msg = setValidationMesages($validator);
            $message = $msg['message'];
            $errors = $msg['errors'];
        } else { 
            $user = Users::where(['id'=>$request->user_id,'password_reset_code'=>$request->password_reset_code])->first();
            if ($user != null) {
                if( $user->phone_otp!= $request->phone_otp){
                    $message = trans('custom.invalid_verification');
                } else {
                    $user->phone_otp = null;
                    $user->password = Hash::make($request->password);
                    $user->save();
                    $status = "1";
                    $message  = trans('custom.password_reset_success');
                }                    
                
            } else {
                $message  = trans('custom.user_not_found');                   
            }
        }
        return response()->json(['status' => $status, 'message' => $message, 'errors' => (object)[], 'oData' => (object)$o_data, 'accessToken' => ""]);

    }    
}
