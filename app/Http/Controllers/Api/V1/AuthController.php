<?php

/** @noinspection PhpUndefinedClassInspection */

namespace App\Http\Controllers\Api\V1;

use App\Http\Controllers\OTPVerificationController;
use Illuminate\Http\Request;
use Carbon\Carbon;
use Validator;
use App\Models\Users;
use Hash;
use DB,App;
use Kreait\Firebase\Database;


class AuthController extends Controller
{
    public function __construct(Database $database)
    {
        $this->database = $database;
        $lang = App::getLocale();
        if(isset($request->lang)) {
            App::setLocale($request->lang);

        }
    }

    public function signup(Request $request)
    {
        $status = "0";
        $message = "";
        $o_data = [];
        $errors = [];
        $user = [];
        $validator = Validator::make($request->all(), [
             'first_name' => ['required', 'string', 'max:255'],
            'last_name' => ['required', 'string', 'max:255'],
            'phone_number' => ['required', 'numeric'],
            'dial_code'=>['required'],
            'device_type' => ['required'],

            'email' => ['required', 'string', 'email', 'max:255', 'unique:users'],
            'password' => ['required', 'string', 'min:8', 'confirmed'],
            'friends_code'=>''
        ],[
            'phone_number.required'=>trans('custom.phone_number_required'),
            'dial_code.required'=>trans('custom.dial_code_required'),
            'first_name.required'=>trans('custom.first_name_required'),
            'last_name.required'=>trans('custom.last_name_required'),
            'email.required'=>trans('custom.email_required'),
            'password.required'=>trans('custom.password_required'),
            'email.unique'=>trans('custom.email_exist'),
            'password.min'=>trans('custom.password_min'),

        ]);


        if ($validator->fails()) {
            $status = "0";
            $msg = setValidationMesages($validator);
            $message = $msg['message'];
            $errors = $msg['errors'];


        } else {
          $valid = 1;
          if($request->friends_code !=null) {
            $checkCodeExist = Users::where('invitation_code',$request->friends_code)->first();
            if($checkCodeExist == null) {
              $valid = 0;
            }
          }
          if($valid == 0 ) {
            $message  = "Friend code is not valid";
          } else
            if (Users::where('email', $request->email)->orWhere('phone_number', $request->phone_number)->first() != null) {
                $message  = trans('custom.user_exist');

            } else {
                $image='';
                if($file = $request->file("image")){
                    
                    $response = image_save($request->file("image"), config('global.user_image_upload_dir'));
                    if ($response['status']) {
                        $image     = $response['link'];
                    }


                }
                $checkExist = \App\Models\TempUser::where('email',$request->email)->get();

                if($checkExist->count()  == 0 ) {
                    $user = new \App\Models\TempUser([
                            'user_type'=>'user',
                            'phone_verified'=>0
                        ]);
                } else {
                    $user = \App\Models\TempUser::find($checkExist->first()->id);
                }

                $user->name = $request->first_name . ' ' . $request->last_name;
                $user->first_name = $request->first_name;
                $user->last_name = $request->last_name;
                $user->email = $request->email;
                $user->user_email = $request->email;
                $user->dial_code = $request->dial_code;
                $user->phone_number = $request->phone_number;
                $user->device_type = $request->device_type;
                $user->fcm_token = $request->fcm_token;
                $user->country_id = (int)$request->country_id;
                $user->city_id = (int)$request->city_id;
                $user->image = ($image)?$image:'';
                $user->password = Hash::make($request->password);
                $user->phone_otp = generate_otp();
                $user->referal_code = $request->friends_code;
                $user->save();
                $otp = $user->phone_otp;
                $name= $user->name;
                $msg = view('email_templates.registration_otp', compact('otp','name'));
                send_email($request->email,'Registration otp',$msg);
                $status = "1";
                $o_data = \App\Models\TempUser::find($user->id);
                $o_data->user_id = $o_data->id;
                unset($o_data->phone_otp);
                unset($o_data->password);
                $message = trans('custom.register_success');
            }
        }
        return response()->json(['status' => $status, 'message' =>$message, 'errors' => (object)$errors, 'oData' => (object)$o_data, 'accessToken' => '']);
    }

    public function resendCode(Request $request)
    {
        $user = \App\Models\TempUser::where('id', $request->user_id)->first();
        $user->phone_otp = generate_otp(); //rand(1000, 9999);
        $otpController = new OTPVerificationController();
        $otp = $user->phone_otp;
        $otpController->send_code($user);
        $name= $user->name;
        $msg = view('email_templates.registration_otp', compact('otp','name'));
        send_email($user->email,'Registration otp',$msg);

        $user->save();
        return response()->json(['status' => "1", 'message' => 'Verification code is sent again', 'errors' => (object)[], 'oData' => (object)[], 'accessToken' => '']);
    }

    public function confirmCode(Request $request)
    {
        $tmpuser = \App\Models\TempUser::where('id', $request->user_id)->first();

        if ($tmpuser->phone_otp == $request->phone_otp) {
            $user = new \App\Models\Users([
                'name' => $tmpuser->first_name . ' ' . $tmpuser->last_name,
                'first_name' => $tmpuser->first_name,
                'last_name' => $tmpuser->last_name,
                'email' => $tmpuser->email,
                'user_email' => $tmpuser->email,
                'dial_code' => $tmpuser->dial_code,
                'phone_number' => $tmpuser->phone_number,
                'phone_verified' => 1,
                'device_type' => $tmpuser->device_type,
                'fcm_token' => $tmpuser->fcm_token,
                'country_id' => $tmpuser->country_id,
                'city_id' => $tmpuser->city_id,
                'image' => $tmpuser->image,
                'password' => $tmpuser->password,
                'phone_otp' => null, // rand(1000, 9999)
                'referal_code' => $tmpuser->referal_code,
                'reg_source' => $tmpuser->referal_code,
                'login_type'=>'N',
                'user_type'=>'user',
                'points'=> config('global.signup_point'),
                'email_verified_at'=>date('Y-m-d H:i:s'),


            ]);

            $user->save();
            $uid = generateuid($user->id);

            $fb_user_refrence = $this->database->getReference('Users/')
                    ->push([
                        'fcm_token' => $tmpuser->fcm_token,
                        'user_name' => $tmpuser->first_name . ' ' . $tmpuser->last_name,
                        'user_id'   => $user->id,
                        'email'     => $user->email
                    ]);

            $i_data['firebase_user_key'] = $fb_user_refrence->getKey();
            $fname= str_replace(' ','-',$user->first_name);
            $fname =  substr($fname,0,3);
            $i_data['invitation_code'] = $fname.rand(1000,9999).$user->id;
            $i_data['uid']             = $uid;
            Users::where(['id' => $user->id])->update($i_data);
            $user->user_access_token = '';
            unset($user->password);
            unset($user->phone_otp);

            if($tmpuser->referal_code !=null) {
                $getFriend = \App\Models\Users::where('invitation_code',trim($tmpuser->referal_code))->update(['wrong_selection_enabled'=>1]);
                $frienddet = \App\Models\Users::where('invitation_code',trim($tmpuser->referal_code))->first();
                if($frienddet !=null ){
                    exec("php ".base_path()."/artisan enable:wrongselection ".$frienddet->id ." > /dev/null 2>&1 & ");
                }
            }

            \App\Models\TempUser::where('id', $tmpuser->id)->delete();
              $tokenResult = $user->createToken('Personal Access Token')->accessToken;
                    $token = $tokenResult->token;
                    Users::where(['id' => $user->id])->update(['access_token' => $token]);
                    $accessToken = $tokenResult->token;

                    $o_data = [
                        'user_id'      =>  $user->id,
                        'uid'          => $uid,
                        'name' => $user->first_name . ' ' . $user->last_name,
                        'first_name' => $user->first_name,
                        'last_name' => $user->last_name,
                        'email' => $user->email,
                        'dial_code' => $user->dial_code,
                        'phone_number' => $user->phone_number,
                        'user_device_type'      =>  $request->device_type,
                        'user_access_token'     =>  $tokenResult->token,
                        'fcm_token'             =>  $request->fcm_token,
                        'country_id' => $user->country_id,
                        'city_id' => $user->city_id,
                         'image'=>($user->image)?$user->image:'',
                         'firebase_user_key'=>$i_data['firebase_user_key'],
                        'updated_on'            =>  gmdate('Y-m-d H:i:s')
                    ];
                    $name = $o_data['name'];
                    $msg = view('email_templates.welcome_mail', compact('o_data','name'));
                    send_email($user->email,'Welcome',$msg);

            return response()->json(['status' => "1", 'message' => 'Your account is successfully verified', 'errors' => (object)[], 'oData' => $o_data, 'accessToken' => $accessToken]);
        } else {
            return response()->json(['status' => "0", 'message' => 'Code does not match, you can request for resending the code', 'errors' => (object)[], 'oData' => (object)[], 'accessToken' => '']);
        }
    }


    public function login(Request $request)
    {

        $status  = "0";
        $message = "";
        $o_data  = [];
        $errors  = [];
        $accessToken = '';

        $validator = Validator::make($request->all(), [
            'password'      => 'required',
            'email'         => 'required|email',
            'fcm_token' => 'required',
            'device_type' => 'required'
        ],[
            'email.required'=>trans('custom.email_required'),
            'password.required'=>trans('custom.password_required')

        ]);


        if ($validator->fails()) {
            $status = "0";
            $msg = setValidationMesages($validator);
            $message = $msg['message'];
            $errors = $msg['errors'];
        } else {
            $user = Users::where('email', $request->email)->first();
            if ($user != null) {
                if (Hash::check($request->password, $user->password)) {

                    $status  = "1";
                    $message = trans('custom.login_success');
                    $tokenResult = $user->createToken('Personal Access Token')->accessToken;
                    $token = $tokenResult->token;
                    Users::where(['id' => $user->id])->update(['access_token' => $token]);
                    $accessToken = $tokenResult->token;

                    $o_data = [
                        'user_id'      =>  $user->id,
                        'uid'      =>  $user->uid,
                        'name' => $user->first_name . ' ' . $user->last_name,
                        'first_name' => $user->first_name,
                        'last_name' => $user->last_name,
                        'email' => $user->email,
                        'dial_code' => $user->dial_code,
                        'phone_number' => $user->phone_number,
                        'user_device_type'      =>  $request->device_type,
                        'user_access_token'     =>  $tokenResult->token,
                        'fcm_token'             =>  $request->fcm_token,
                        'country_id' => $user->country_id,
                        'city_id' => $user->city_id,
                        'image'=>($user->image)?$user->image:'',
                        'updated_on'            =>  gmdate('Y-m-d H:i:s'),
                        'total_earning' => $user->total_earning,
                        'wrong_selection_enabled' => $user->wrong_selection_enabled,
                        'points' => $user->points,
                        'wallet'=>$user->wallet,
                        'firebase_user_key'=>$user->firebase_user_key,
                        'invitation_link' => url('invitation/'.$user->invitation_code)
                    ];
                    $i_data=[
                        'fcm_token'    =>  $request->fcm_token,
                    ];
                    if ( empty($user->firebase_user_key) ) {
                        $fb_user_refrence = $this->database->getReference('Users/')
                                ->push([
                                    'fcm_token' => $request->fcm_token,
                                    'user_name' => $o_data['name'],
                                    'user_id'   => $user->id,
                                    'email'     => $user->email
                                ]);

                        $i_data['firebase_user_key'] = $fb_user_refrence->getKey();

                        $o_data['firebase_user_key'] = $i_data['firebase_user_key'];

                    } else {
                        $this->database->getReference('Users/' . $user->firebase_user_key . '/')->update([
                                    'fcm_token' => $request->fcm_token,
                                    'user_name' => $user->name,
                                    'user_id'   => $user->id,
                                    'email'     => $user->email
                                ]);
                    }
                    Users::where(['id' => $user->id])->update($i_data);

                } else {
                    $status  = "0";
                    $message = trans('custom.incorrect_login');
                }
            } else {
                $status  = "0";
                $message = trans('custom.incorrect_login');
            }
        }
        return response()->json(['status' => $status, 'message' => $message, 'errors' => (object)$errors, 'oData' => (object)$o_data, 'accessToken' => $accessToken, 'is_guest' => false]);
    }



    public function logout(Request $request)
    {
        $user = Users::find($request->user_id);

        $validator = Validator::make($request->all(), [
            'access_token' => 'required',

        ]);
        if ($validator->fails()) {
            $message = "Session expired";
            $errors = $validator->messages();

        } else {
            $User = getUserData($request);
            $user = Users::find($User->id);
            if ($user->access_token != $request->access_token) {
                $message = "Invalid token";

            }
            $user->access_token = null;
            $user->fcm_token = null;
            $user->save();
        }

        return response()->json(['status' => "1", 'message' => trans('custom.logout_success'), 'errors' => (object)[], 'oData' => (object)[], 'accessToken' => '']);
    }

    public function socialLogin(Request $request)
    {
        $status  = "0";
        $message = "";
        $o_data  = [];
        $errors  = [];
        $accessToken = '';
        $validator = Validator::make($request->all(), [
            'email'         => 'required',
            'name' => 'required',
            'device_type' => 'required',
            'fcm_token' => 'required',
            'social_key' => 'required',
        ]);


        if ($validator->fails()) {
            $message = "Validation error occured";
            $errors = $validator->messages();
            return response()->json(['status' => "0", 'message' => $message, 'errors' => (object)$errors, 'oData' => (object)[], 'accessToken' => '']);
        } else {
            if (Users::where('email', $request->email)->where('login_type','N')->first() != null) {
                return response()->json(['status' => "0", 'message' => 'Email already used for normal login', 'errors' => (object)[], 'oData' => (object)[], 'accessToken' => '']);
            }
            else if (Users::where('email', $request->email)->first() != null) {
                $user = Users::where('email', $request->email)->first();
            } else {
                $user = new Users([
                    'name' => $request->name,
                    'email' => $request->email,
                    'device_type' => $request->device_type,
                    'points'=> config('global.signup_point'),
                    'fcm_token' => $request->fcm_token,
                    'password' => Hash::make(uniqid()),
                    'phone_otp' => 1234, // rand(1000, 9999)
                    'social_key' => $request->social_key,
                    'email_verified_at' => Carbon::now(),
                    'login_type'=>'S'
                ]);
                $user->save();
                $uid = generateuid($user->id);
                $i_data['uid']             = $uid;
                $fname= str_replace(' ','-',$request->first_name);
                $fname =  substr($fname,0,3);
                $i_data['invitation_code'] = $fname.rand(1000,9999).$user->id;
                Users::where(['id' => $user->id])->update($i_data);
            }
            $status = "1";
            $tokenResult = $user->createToken('Personal Access Token')->accessToken;
            $token = $tokenResult->token;
            Users::where(['id' => $user->id])->update(['access_token' => $token]);
            $accessToken = $tokenResult->token;

                 $o_data = [
                        'user_id'      =>  $user->id,
                        'name' => $user->name,
                        'first_name' => ($user->first_name)??'',
                        'last_name' => ($user->last_name)??'',
                        'email' => ($user->email)??'',
                        'dial_code' => ($user->dial_code)??'',
                        'phone_number' => ($user->phone_number)??'',
                        'user_device_type'      =>  $request->device_type,
                        'user_access_token'     =>  $tokenResult->token,
                        'fcm_token'             =>  $request->fcm_token,
                        'country_id' => ($user->country_id)??'',
                        'city_id' => ($user->city_id)??'',
                        'image'=>$user->image,
                        'firebase_user_key'=>$user->firebase_user_key,
                        'updated_on'            =>  gmdate('Y-m-d H:i:s')
                    ];

            $i_data=[
                        'fcm_token'    =>  $request->fcm_token,
                    ];
                    if ( empty($user->firebase_user_key) ) {
                        $fb_user_refrence = $this->database->getReference('Users/')
                                ->push([
                                    'fcm_token' => $request->fcm_token,
                                    'user_name' => $o_data['name'],
                                    'user_id'   => $user->id,
                                    'email'     => $user->email
                                ]);

                        $i_data['firebase_user_key'] = $fb_user_refrence->getKey();

                        $o_data['firebase_user_key'] = $i_data['firebase_user_key'];
                    } else {
                        $this->database->getReference('Users/' . $user->firebase_user_key . '/')->update([
                                    'fcm_token' => $request->fcm_token,
                                    'user_name' => $user->name,
                                    'user_id'   => $user->id,
                                    'email'     => $user->email
                                ]);
                    }
                    Users::where(['id' => $user->id])->update($i_data);
            // $o_data = [
            //     'user_id' => $user->id,
            //     'type' => $user->user_type,
            //     'name' => $user->name,
            //     'first_name' => $user->first_name,
            //     'last_name' => $user->last_name,
            //     'email' => $user->email,
            //     'avatar' => isset($user->avatar) ? $user->avatar : '',
            //     'phone_number' => isset($user->phone_number) ? $user->phone_number : '',
            //     'dial_code' => $user->dial_code,
            //     'country_id' => $user->country_id,
            //     'city_id' => $user->city_id,
            // ];
        }
        return response()->json(['status' => $status, 'message' => 'successfully logged in', 'errors' => (object)$errors, 'oData' => (object)$o_data, 'accessToken' => $accessToken, 'is_guest' => false]);
    }

  public function walletLogin(Request $request)
    {
        $status  = "0";
        $message = "";
        $o_data  = [];
        $errors  = [];
        $accessToken = '';
        $validator = Validator::make($request->all(), [
            'wallet_address' => 'required',
            'device_type' => 'required',
            'fcm_token' => 'required'
        ]);


        if ($validator->fails()) {
            $message = "Validation error occured";
            $errors = $validator->messages();
            return response()->json(['status' => "0", 'message' => $message, 'errors' => (object)$errors, 'oData' => (object)[], 'accessToken' => '']);
        } else {
            if (Users::where('email','ilike', trim($request->wallet_address))->first() != null) {
                $user = Users::where('email','ilike', $request->wallet_address)->first();
            } else {
                $user = new Users([
                    'name' => '',
                    'email' => $request->wallet_address,
                    'wallet_address' => $request->wallet_address,
                    'device_type' => $request->device_type,
                    'fcm_token' => $request->fcm_token,
                    'password' => Hash::make(uniqid()),
                    'phone_otp' => 1234, // rand(1000, 9999)
                    'social_key' => '',
                    'status' => 1,
                    'email_verified_at' => Carbon::now()
                ]);
                $user->save();
            }
            $status = "1";
            $tokenResult = $user->createToken('Personal Access Token')->accessToken;
            $token = $tokenResult->token;
            Users::where(['id' => $user->id])->update(['access_token' => $token]);
            $accessToken = $tokenResult->token;

                 $o_data = [
                        'user_id'      =>  $user->id,
                        'name' => $user->first_name . ' ' . $user->last_name,
                        'first_name' => ($user->first_name)??'',
                        'last_name' => ($user->last_name)??'',
                        'email' => ($user->user_email)??'',
                        'dial_code' => ($user->dial_code)??'',
                        'phone_number' => ($user->phone_number)??'',
                        'wallet_address' => ($user->wallet_address)??'',
                        'firebase_user_key' => ($user->firebase_user_key)??'',
                        'user_device_type'      =>  $request->device_type,
                        'user_access_token'     =>  $tokenResult->token,
                        'fcm_token'             =>  $request->fcm_token,
                        'country_id' => ($user->country_id)??'',
                        'city_id' => ($user->city_id)??'',
                        'updated_on'            =>  gmdate('Y-m-d H:i:s')
                    ];
            $i_data=[
                        'fcm_token'    =>  $request->fcm_token,
                    ];
                    if ( empty($user->firebase_user_key) ) {
                        $fb_user_refrence = $this->database->getReference('Users/')
                                ->push([
                                    'fcm_token' => $request->fcm_token,
                                    'user_name' => $o_data['name'],
                                    'user_id'   => $user->id,
                                    'email'     => $user->email
                                ]);

                        $i_data['firebase_user_key'] = $fb_user_refrence->getKey();


                    } else {
                        $this->database->getReference('Users/' . $user->firebase_user_key . '/')->update([
                                    'fcm_token' => $request->fcm_token,
                                    'user_name' => $user->name,
                                    'user_id'   => $user->id,
                                    'email'     => $user->email
                                ]);
                    }
                    Users::where(['id' => $user->id])->update($i_data);
            // $o_data = [
            //     'user_id' => $user->id,
            //     'type' => $user->user_type,
            //     'name' => $user->name,
            //     'first_name' => $user->first_name,
            //     'last_name' => $user->last_name,
            //     'email' => $user->email,
            //     'avatar' => isset($user->avatar) ? $user->avatar : '',
            //     'phone_number' => isset($user->phone_number) ? $user->phone_number : '',
            //     'dial_code' => $user->dial_code,
            //     'country_id' => $user->country_id,
            //     'city_id' => $user->city_id,
            // ];
        }
        return response()->json(['status' => $status, 'message' => 'successfully logged in', 'errors' => (object)$errors, 'oData' => (object)$o_data, 'accessToken' => $accessToken, 'is_guest' => false]);
    }

    public function skip_login()
    {

        return response()->json(['status' => "1", 'message' => 'successfully logged in', 'errors' => (object)[], 'oData' => (object)[], 'accessToken' => '', 'is_guest' => false]);
    }

    protected function loginSuccess($tokenResult, $user)
    {
        $token = $tokenResult->token;
        $tokenResult->expires_at = Carbon::now()->addWeeks(100);
        // $token->save();
        $users = [];
        $is_guest = true;
        if (!empty($user)) {
            $is_guest = false;
            $users = [
                'id' => $user->id,
                'type' => $user->user_type,
                'name' => $user->name,
                'email' => $user->email,
                'avatar' => isset($user->avatar) ? $user->avatar : '',
                //  'avatar_original' => api_asset($user->avatar_original),
                'phone_number' => isset($user->phone_number) ? $user->phone_number : ''
            ];
        }

        $user->access_token = $token;
        $user->save();

        return response()->json([
            'result' => true,
            'message' => 'Successfully logged in',
            'access_token' => $token,
            'token_type' => 'Bearer',
            'is_guest' => $is_guest,
            'expires_at' => Carbon::parse($tokenResult->expires_at)->toDateTimeString(),
            'user' => $users
        ]);
    }


    public function socialmediaLogin(Request $request)
    {
        $status  = "0";
        $message = "";
        $o_data  = [];
        $errors  = [];
        $accessToken = '';
        $validator = Validator::make($request->all(), [
            'email'         => 'required',
            'name' => 'required',
            'device_type' => 'required',
            'fcm_token' => 'required',
            'social_key' => 'required',
        ]);


        if ($validator->fails()) {
            $message = "Validation error occured";
            $errors = $validator->messages();
            return response()->json(['status' => "0", 'message' => $message, 'errors' => (object)$errors, 'oData' => (object)[], 'accessToken' => '']);
        } else {
            $checkNormalExist = Users::where('email', $request->email)->where('login_type','N')->first();
            if($checkNormalExist!=null) {
                return response()->json(['status' => "0", 'message' => 'Email already exist for normal login', 'errors' => (object)$errors, 'oData' => (object)[], 'accessToken' => '']);
            }
            else if (Users::where('email', $request->email)->where('login_type','S')->first() != null) {
                $user = Users::where('email', $request->email)->where('login_type','S')->first();
            } else {
                $checkExist = \App\Models\TempUser::where('email',$request->email)->get();

                if($checkExist->count()  == 0 ) {
                    $user = new \App\Models\TempUser([
                            'user_type'=>'user',
                            'login_type'=>1
                        ]);
                } else {
                    $user = \App\Models\TempUser::find($checkExist->first()->id);
                }
                $user->name = $request->name;
                $user->first_name = $request->name;
                $user->last_name = '';
                $user->email = $request->email;
                $user->user_email = $request->email;
                $user->dial_code = '';
                $user->phone_number = '';
                $user->device_type = $request->device_type;
                $user->fcm_token = $request->fcm_token;
                $user->country_id = (int)$request->country_id;
                $user->city_id = (int)$request->city_id;
                $user->image = '';
                $user->password = '';
                $user->phone_otp = '9999';
                $user->referal_code = '';
                $user->save();
                $tokenResult = $user->createToken('Personal Access Token')->accessToken;
                $token = $tokenResult->token;
                $user->temp_token  = $token;
                $user->save();
                return response()->json(['status' => "1", 'message' => 'Proceed to next step', 'errors' => (object)$errors, 'oData' => (object)[], 'accessToken' => $token]);
                
            }
            $status = "1";
            $tokenResult = $user->createToken('Personal Access Token')->accessToken;
            $token = $tokenResult->token;
            Users::where(['id' => $user->id])->update(['access_token' => $token]);
            $accessToken = $tokenResult->token;

            $o_data = [
                        'user_id'      =>  $user->id,
                        'name' => $user->name,
                        'first_name' => ($user->first_name)??'',
                        'last_name' => ($user->last_name)??'',
                        'email' => ($user->email)??'',
                        'dial_code' => ($user->dial_code)??'',
                        'phone_number' => ($user->phone_number)??'',
                        'user_device_type'      =>  $request->device_type,
                        'user_access_token'     =>  $tokenResult->token,
                        'fcm_token'             =>  $request->fcm_token,
                        'country_id' => ($user->country_id)??'',
                        'city_id' => ($user->city_id)??'',
                        'image'=>$user->image,
                        'firebase_user_key'=>$user->firebase_user_key,
                        'updated_on'            =>  gmdate('Y-m-d H:i:s')
                    ];

            $i_data=[
                        'fcm_token'    =>  $request->fcm_token,
                    ];
            if ( empty($user->firebase_user_key) ) {
                $fb_user_refrence = $this->database->getReference('Users/')
                        ->push([
                            'fcm_token' => $request->fcm_token,
                            'user_name' => $o_data['name'],
                            'user_id'   => $user->id,
                            'email'     => $user->email
                        ]);

                $i_data['firebase_user_key'] = $fb_user_refrence->getKey();

                $o_data['firebase_user_key'] = $i_data['firebase_user_key'];
            } else {
                $this->database->getReference('Users/' . $user->firebase_user_key . '/')->update([
                            'fcm_token' => $request->fcm_token,
                            'user_name' => $user->name,
                            'user_id'   => $user->id,
                            'email'     => $user->email
                        ]);
            }
            Users::where(['id' => $user->id])->update($i_data);
            
        }
        return response()->json(['status' => $status, 'message' => 'successfully logged in', 'errors' => (object)$errors, 'oData' => (object)$o_data, 'accessToken' => $accessToken, 'is_guest' => false]);
    }

    public function addPhone(Request $request)
    {

       $status = "0";
        $message = "";
        $o_data = [];
        $errors = [];
        $validator = Validator::make(
            $request->all(),
            [
                'temp_token'=>'required',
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
            $checkAlreadyExist  = Users::where('dial_code',$request->dial_code)->where('phone_number',$request->phone_number)->first();
            if($checkAlreadyExist == null) { 
                $user = \App\Models\TempUser::where('temp_token',$request->temp_token)->first();

                $otp = generate_otp();
                \App\Models\TempUser::where('temp_token',$request->temp_token)->update([
                                                    'phone_number' => $request->phone_number,
                                                    'dial_code'=>$request->dial_code,
                                                   
                                                    'phone_otp' => $otp 
                                                ]);
                $name  = $user->name;
                $msg = view('email_templates.registration_otp', compact('otp','name'));
                send_email($user->email,'Registration otp',$msg);
                $message = trans('custom.otp_send_success');
            } else {
                $status = "0";
                $message = "Mobile number already exist";
            }
        }        
        return response()->json(['status' => $status, 'message' => $message, 'errors' => (object)[], 'oData' => (object)[], 'accessToken' => '']); 
    }

    public function verifySocialCodePhone(Request $request)
    {
        $status = "0";
        $message = "";
        $o_data = [];
        $errors = [];
        $validator = Validator::make(
            $request->all(),
            [
                'temp_token'  => 'required',               
                'phone_otp'  => 'required'
            ]
        );

        if ($validator->fails()) {
            $message = "Validation error occured";
            $msg = setValidationMesages($validator);
            $message = $msg['message'];
            $errors = $msg['errors'];
        } else {
            $user = \App\Models\TempUser::where('temp_token',$request->temp_token)->get()->first(); 

            if ($user == null) {
                $message = "Invalid token";
                return response()->json(['status' => "0", 'message' => $message, 'errors' => (object)[], 'oData' => (object)[], 'accessToken' => '']);
            }
            if ($user->phone_otp == $request->phone_otp) {
                $status = "1";
                $tmpuser = $user;
                $user = new \App\Models\Users([
                'name' => $tmpuser->first_name . ' ' . $tmpuser->last_name,
                'first_name' => $tmpuser->first_name,
                'last_name' => $tmpuser->last_name,
                'email' => $tmpuser->email,
                'user_email' => $tmpuser->email,
                'dial_code' => $tmpuser->dial_code,
                'phone_number' => $tmpuser->phone_number,
                'phone_verified' => 1,
                'device_type' => $tmpuser->device_type,
                'fcm_token' => $tmpuser->fcm_token,
                'country_id' => $tmpuser->country_id,
                'city_id' => $tmpuser->city_id,
                'image' => $tmpuser->image,
                'password' => $tmpuser->password,
                'phone_otp' => null, // rand(1000, 9999)
                'referal_code' => $tmpuser->referal_code,
                'reg_source' => $tmpuser->referal_code,
                'login_type'=>'S',
                'user_type'=>'user',
                'points'=> config('global.signup_point'),
                'email_verified_at'=>date('Y-m-d H:i:s'),


            ]);

            $user->save();
            $uid = generateuid($user->id);

            $fb_user_refrence = $this->database->getReference('Users/')
                    ->push([
                        'fcm_token' => $tmpuser->fcm_token,
                        'user_name' => $tmpuser->first_name . ' ' . $tmpuser->last_name,
                        'user_id'   => $user->id,
                        'email'     => $user->email
                    ]);

            $i_data['firebase_user_key'] = $fb_user_refrence->getKey();
            $fname= str_replace(' ','-',$user->first_name);
            $fname =  substr($fname,0,3);
            $i_data['invitation_code'] = $fname.rand(1000,9999).$user->id;
            $i_data['uid']             = $uid;
            Users::where(['id' => $user->id])->update($i_data);
            $user->user_access_token = '';
            unset($user->password);
            unset($user->phone_otp);

            if($tmpuser->referal_code !=null) {
                $getFriend = \App\Models\Users::where('invitation_code',trim($tmpuser->referal_code))->update(['wrong_selection_enabled'=>1]);
                $frienddet = \App\Models\Users::where('invitation_code',trim($tmpuser->referal_code))->first();
                if($frienddet !=null ){
                    exec("php ".base_path()."/artisan enable:wrongselection ".$frienddet->id ." > /dev/null 2>&1 & ");
                }
            }

            \App\Models\TempUser::where('id', $tmpuser->id)->delete();
              $tokenResult = $user->createToken('Personal Access Token')->accessToken;
            $token = $tokenResult->token;
            Users::where(['id' => $user->id])->update(['access_token' => $token]);
            $accessToken = $tokenResult->token;

            $o_data = [
                'user_id'      =>  $user->id,
                'uid'          => $uid,
                'name' => $user->first_name . ' ' . $user->last_name,
                'first_name' => $user->first_name,
                'last_name' => $user->last_name,
                'email' => $user->email,
                'dial_code' => $user->dial_code,
                'phone_number' => $user->phone_number,
                'user_device_type'      =>  $request->device_type,
                'user_access_token'     =>  $tokenResult->token,
                'fcm_token'             =>  $request->fcm_token,
                'country_id' => $user->country_id,
                'city_id' => $user->city_id,
                 'image'=>($user->image)?$user->image:'',
                 'firebase_user_key'=>$i_data['firebase_user_key'],
                'updated_on'            =>  gmdate('Y-m-d H:i:s')
            ];
            $name = $o_data['name'];
            $msg = view('email_templates.welcome_mail', compact('o_data'));
            send_email($user->email,'Welcome',$msg);
                $message = trans('custom.phone_verified');
                
            } else {
                $message = trans('custom.code_mismatch');;
                
            }
        }
        
        return response()->json(['status' => $status, 'message' => $message, 'errors' => (object)$errors, 'oData' => (object)[], 'accessToken' => '']);
    }



}
