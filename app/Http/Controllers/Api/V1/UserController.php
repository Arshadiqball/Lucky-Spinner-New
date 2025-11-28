<?php

namespace App\Http\Controllers\Api\V1;

use App\Http\Resources\V1\UserCollection;
use App\User;
use Illuminate\Http\Request;
use Lcobucci\JWT\Parser;
use Validator;
use App\Models\Users;
use Hash;
use DB,App;

class UserController extends Controller
{
     public function __construct()
    {
        
        $lang = App::getLocale();
        if(isset($request->lang)) {
            App::setLocale($request->lang);
            
        }
    }
    public function info($id)
    {
        return new UserCollection(User::where('id', $id)->get());
    }

    public function updateName(Request $request)
    {
        $user = User::findOrFail($request->user_id);
        $user->update([
            'name' => $request->name
        ]);
        return response()->json([
            'message' => 'Profile information has been updated successfully'
        ]);
    }

    public function getUserInfoByAccessToken(Request $request)
    {
        //$token = $request->bearerToken();
        $token = $request->access_token;

        $false_response = [
            'result' => false,
            'id' => 0,
            'name' => "",
            'email' => "",
            'avatar' => "",
            'avatar_original' => "",
            'phone' => ""
        ];

        if($token == "" || $token == null){
            return response()->json($false_response);
        }

        try {
            $token_id = (new Parser())->parse($token)->getClaims()['jti']->getValue();
        } catch (\Exception $e) {
            return response()->json($false_response);
        }

        $oauth_access_token_data =  DB::table('oauth_access_tokens')->where('id', '=', $token_id)->first();

        if($oauth_access_token_data == null){
            return response()->json($false_response);
        }

        $user = User::where('id', $oauth_access_token_data->user_id)->first();

        if ($user == null) {
            return response()->json($false_response);

        }

        return response()->json([
            'result' => true,
            'id' => $user->id,
            'name' => $user->name,
            'email' => $user->email,
            'avatar' => $user->avatar,
            'avatar_original' => api_asset($user->avatar_original),
            'phone' => $user->phone
        ]);

    }

    public function update_profile(Request $request)
    {    
        
        $status = "0";
        $message = "";
        $o_data = [];
        $errors = [];
        $validator = Validator::make($request->all(), [    
            'first_name'      => 'required',             
            'last_name'      => 'required',                    
            'phone_number'         => '',
            'image'     =>'',
            'birthday'=>''
        ],[          
            'first_name.required'=>trans('custom.first_name_required'),
            'last_name.required'=>trans('custom.last_name_required'),          

        ]);

        if ($validator->fails()) {
            $message = "Validation error occured";
            $msg = setValidationMesages($validator);
            $message = $msg['message'];
            $errors = $msg['errors'];
        } else {
            $access_token  = $request->access_token;
            if (isset($access_token) && $access_token != "") {
                $access_token  = $request->access_token;
                $current_user  = Users::where('access_token', $access_token)->first();

                if (empty($current_user)) {
                    $message = "Invalid token";
                    return response()->json(['status' => "0", 'message' => $message, 'errors' => (object)[], 'oData' => (object)[], 'accessToken' => '']);
                }
                
                $image = $current_user->image;         

                if($file = $request->file("image")){    
                    $response = image_save($request->file("image"), config('global.user_image_upload_dir'));
                    if ($response['status']) {
                        $image     = $response['link'];
                    }

                     
                }
                $upData = [
                        'name' => $request->first_name.' '. $request->last_name,
                        'first_name' => $request->first_name,
                        'last_name' => $request->last_name,
                        'image' => $image, 
                        'gender' =>$request->gender ?? '',
                        'updated_at' => gmdate('Y-m-d H:i:s')
                    ];
                if(isset($request->birthday)) {
                    $upData['birthday'] = date('Y-m-d',strtotime($request->birthday));
                    // if( ($current_user->birthday == NULL ||$current_user->birthday == "") && isset($request->birthday)) {
                    //     $upData['points'] = $current_user->points+config('global.birthday_point');
                    // }
                }

                $aUpdateUser = Users::where('id', $current_user->id)
                    ->update($upData);

                if ($aUpdateUser) {

                    $data  = getUserDetails($request);                
                    $o_data = convert_all_elements_to_string($data);
                    $message = trans('custom.profile_updated');
                    
                } else {
                    $message = trans('custom.error_profile_update');
                    
                }
            }       

            
        }
        return response()->json(['status' => "1", 'message' => $message, 'errors' => (object)[], 'oData' => (object)$o_data, 'accessToken' => '']);
        
        
    }

    public function user(Request $request)
    {
        $validator = Validator::make($request->all(), [
            'access_token'  => 'required'
        ]);

        if ($validator->fails()) {
            $message = "Validation error occured";
            $errors = $validator->messages();
            return response()->json(['status' => "0", 'message' => $message, 'errors' => (object)$errors, 'oData' => (object)[], 'accessToken' => '']);
        }
        $access_token  = $request->access_token;
        if (isset($access_token) && $access_token != "") {
            
            $current_user  = getUserDetails($request);

            if (empty($current_user)) {
                $message = "Invalid token";                
                return response()->json(['status' => "0", 'message' => $message, 'errors' => (object)[], 'oData' => (object)[], 'accessToken' => '']);
            } else {             
                $current_user = convert_all_elements_to_string($current_user);
                return response()->json(['status' => "1", 'message' => 'Data fetched successfully', 'errors' => (object)[], 'oData' => (object)$current_user, 'accessToken' => $access_token]);
            }
        }
        $message = "Session Expired.";
        return response()->json(['status' => "1", 'message' => $message, 'errors' => (object)[], 'oData' => (object)[], 'accessToken' => '']);
    }

    public function change_phone(Request $request)
    {

        $status = "0";
        $message = "";
        $o_data = [];
        $errors = [];
        $validator = Validator::make(
            $request->all(),
            [
                 
                'dial_code'=>'required',
                'phone_number'  => 'required'
            ],
            [
            'phone_number.required'=>trans('custom.phone_number_required'),
            'dial_code.required'=>trans('custom.dial_code_required'),          

            ]
        );
        if ($validator->fails()) {
            $message = "Validation error occured";
            $msg = setValidationMesages($validator);
            $message = $msg['message'];
            $errors = $msg['errors'];
        } else {
            $status = "1";
            $User = getUserData($request);
            $user = Users::findOrFail($User->id);
            $otp = generate_otp();
            Users::where('id', $User->id)->update([
                                                'temp_phone_number' => $request->phone_number,
                                                'temp_dial_code'=>$request->dial_code,
                                                'phone_verified' => 0,
                                                'phone_otp' => $otp 
                                            ]);
           
            $msg = view('email_templates.change_phone', compact('otp'));
            send_email($user->email,'Verify mobile number',$msg);
            $message = trans('custom.otp_send_success');
        }        
        return response()->json(['status' => $status, 'message' => $message, 'errors' => (object)[], 'oData' => (object)[], 'accessToken' => '']);
    }

    public function confirmCodePhone(Request $request)
    {
        $status = "0";
        $message = "";
        $o_data = [];
        $errors = [];
        $validator = Validator::make(
            $request->all(),
            [
                'access_token'  => 'required',               
                'phone_otp'  => 'required'
            ]
        );

        if ($validator->fails()) {
            $message = "Validation error occured";
            $msg = setValidationMesages($validator);
            $message = $msg['message'];
            $errors = $msg['errors'];
        } else {
            $user = getUserData($request); 
            if ($request->access_token != $user->access_token) {
                $message = "Invalid token";
                return response()->json(['status' => "0", 'message' => $message, 'errors' => (object)[], 'oData' => (object)[], 'accessToken' => '']);
            }
            if ($user->phone_otp == $request->phone_otp) {
                $status = "1";
                $user->phone_number = $user->temp_phone_number;
                $user->dial_code    = $user->temp_dial_code;
                $user->phone_verified = 1;
                $user->temp_phone_number = "";
                $user->temp_dial_code = "";
                $user->phone_otp = null;
                $user->save();
                $message = trans('custom.phone_verified');
                
            } else {
                $message = trans('custom.code_mismatch');;
                
            }
        }
        
        return response()->json(['status' => $status, 'message' => $message, 'errors' => (object)$errors, 'oData' => (object)[], 'accessToken' => '']);
    }

    public function resendCodePhone(Request $request)
    {
        $status = "0";
        $message = "";
        $o_data = [];
        $errors = [];
        $validator = Validator::make(
            $request->all(),
            [
                'access_token'  => 'required'
                
            ]
        );

        if ($validator->fails()) {
            $message = "Validation error occured";
            $msg = setValidationMesages($validator);
            $message = $msg['message'];
            $errors = $msg['errors'];            
        } else {
            $user = Users::where('id', $request->user_id)->first();
            if ($request->access_token != $user->access_token) {
                $message = "Invalid token";
                return response()->json(['status' => "0", 'message' => $message, 'errors' => (object)[], 'oData' => (object)[], 'accessToken' => '']);
            }
            $user->phone_otp = generate_otp();    
            if($user->save()){
                $status = "1";
                $message = trans('custom.code_resend');
            }
        }
        

        return response()->json(['status' => $status, 'message' => $message, 'errors' => (object)$errors, 'oData' => (object)[], 'accessToken' => '']);
    }

    public function change_password(Request $request)
    {

        $status = "0";
        $message = "";
        $o_data = [];
        $errors = [];
        $validator = Validator::make(
            $request->all(),
            [                     
                'old_password'  => 'required|min:8',
                'password'  => 'required|min:8|confirmed'
            ],
            [                     
                'old_password.required'  => trans('custom.old_password_required'),
                'password.required'  => trans('custom.password_required'),
                'password.min'  => trans('custom.password_min'),
            ]
        );

        if ($validator->fails()) {
            $message = "Validation error occured";            
            $msg = setValidationMesages($validator);
            $message = $msg['message'];
            $errors = $msg['errors'];
            
        } else {
            $User = getUserData($request);
            $user = Users::findOrFail($User->id);
           
            if (Hash::check($request->old_password, $user->password)) {
                $user->fill([
                    'password' => Hash::make($request->password)
                ])->save();
                $status = "1"; 
                $message = trans('custom.password_updated');
                
            } else {
                $message = trans('custom.incorrect_oldpass');               
                
            }
        }
        
        return response()->json(['status' => $status, 'message' => $message, 'errors' => (object)$errors, 'oData' => (object)[], 'accessToken' => '']);
    }

    public function redeem_amount(Request $request)
    {

        $status = "0";
        $message = "";
        $o_data = [];
        $errors = [];
        $validator = Validator::make(
            $request->all(),
            [                     
                'amount'  => 'required',
                'payment_method_id'  => 'required',
                'payment_reference'  => 'required'
            ]
        );

        if ($validator->fails()) {
            $message = "Validation error occured";            
            $msg = setValidationMesages($validator);
            $message = $msg['message'];
            $errors = $msg['errors'];
            
        } else {
            $User = getUserData($request); 
            if($User->wallet >= $request->amount && $request->amount > 0) {
                $userobj = \App\Models\Users::find($User->id);
                $obj = new \App\Models\PaymentReport();
                $obj ->user_id  = $User->id;
                $obj->total_amount =  $userobj->wallet ;

                $userobj->wallet = $userobj->wallet-($request->amount);
                $userobj->save();

                
                $obj->current_wallet_amount = $userobj->wallet;
                $obj ->redeem_amount  = $request->amount;                
                $obj ->payment_gateway  = $request->payment_method_id;
                $obj->payment_gateway_account = $request->payment_reference;
                $obj->transaction_type = 2;
                $obj->save();
                $username = $User->name ?? 'User';
                $emailContent = view('email_templates.redeem_request', compact('username'))->render();
                send_email($User->email, 'Prize Collection Request Received', $emailContent);
                
                
                
                $status = "1";
                $message ="It will take 3-4 working days to receive the amount & you will receive receipt in email";


            } else {
                $message = "Enough amount not in wallet";
            }
        }
         return response()->json(['status' => $status, 'message' => $message, 'errors' => (object)$errors, 'oData' => (object)[], 'accessToken' => '']);
    }

    public function enableWrongSelection(Request $request)
    {

        $status = "0";
        $message = "";
        $o_data = [];
        $errors = [];
        $validator = Validator::make(
            $request->all(),
            [                     
                'access_token'  => 'required',
                
            ]
        );

        if ($validator->fails()) {
            $message = "Validation error occured";            
            $msg = setValidationMesages($validator);
            $message = $msg['message'];
            $errors = $msg['errors'];
            
        } else {
            $User = getUserData($request); 
            $o_data['invitation_code'] = $User->invitation_code;
            $o_data['invitation_link'] = url('invitation/'.$User->invitation_code);
            if($User->wrong_selection_enabled == 0 ) {
                $User ->request_wrong_selection_enable = 1;
                $User ->save();
                $status = "1";
                $message = "Wrong selection enabled";
            } else {
                $message = "Wrong selection already enabled";
            }
            
        }
        return response()->json(['status' => $status, 'message' => $message, 'errors' => (object)$errors, 'oData' => (object)$o_data, 'accessToken' => '']);
    }
}
