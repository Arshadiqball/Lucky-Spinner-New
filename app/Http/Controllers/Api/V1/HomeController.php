<?php

namespace App\Http\Controllers\Api\V1;
use App\Models\ContactUsSetting;
use App\Notifications\EmailVerificationNotification;
use App\Models\Contest;
use App\Models\ContestRounds;
use App\Models\ContestResult;
use Illuminate\Http\Request;
use App\Models\ContactUsQueries;
use App\Models\Users;
use App\Models\Article;
use Validator;
use DB,App;
use DateTime;
use Kreait\Firebase\Database;

class HomeController extends Controller
{
    public function __construct(Database $database)
    {
        $this->database = $database;
        $lang = App::getLocale();
        if(isset($request->lang)) {
            App::setLocale($request->lang);
            
        }
    }

    
    

    
    
    
    public function submit_result(Request $request)
    {
        $status = "0";
        $message = "";
        $o_data = [];
        $errors = [];
        $validator = Validator::make(
            $request->all(),
            [
                'contest_id' => 'required',
                'round_id' => 'required',
                'user_id' => 'required',
                'user_prediction' => 'required',
                'access_token' => 'required',
            ]
        );

        if ($validator->fails()) {
            $status = "0";
            $msg = setValidationMesages($validator);
            $message = $msg['message'];
            $errors = $msg['errors'];
        } else {
            $userData = getUserData($request); 
            $contest = \App\Models\Contest::find($request->contest_id);
            if($contest ==null) {
                $message = "Invalid Contest";
            } else {
                $count = ContestResult::where(['user_id'=>$userData->id,'contest_id'=>$request->contest_id,'round_id'=>$request->round_id])->get()->count();
            if(!empty($count)){                
                $message = "Prediction already submitted!!!";
            } else {
                $record = Contest::find($request->contest_id);
                if ($record) {
                     if( date('Y-m-d H:i:s',strtotime("$record->start_date $record->start_time"))<date('Y-m-d H:i:s')){
                        $message = 'Updation failed, Contest started or expired';
                        
                     }
                }
                $record1 = ContestRounds::where(['contest_id'=>$request->contest_id,'id'=>$request->round_id])->orderBy('id','ASC')->first();
                  if ($record1) {
                    if($record1->start==1 ){
                        $message = 'Sorry,Spinning has already started';
                        
                    }
                }       
            
                $result=new ContestResult();
                $result->user_id=$userData->id;
                $result->contest_id=$request->contest_id;
                $result->round_id=$request->round_id;
                $result->user_prediction=$request->user_prediction;
                $result->points=0;                
               if ($result->save()) {
                  $data= ContestResult::where(['contest_id'=>$request->contest_id,'round_id'=>$request->round_id,'user_id'=>$userData->id])->get();
                  
                  $this->database->getReference('contestDetail/'.$request->contest_id.'/user_predictions/'.$userData->id.'/'.$request->round_id)
                                                ->update(['prediction'=>$request->user_prediction,
                                                        'corrected_answer'=>"0"
                                                ]);

                  $status  ="1";
                  $message = 'Prediction submited Successfully';
                    
                } else {
                    $message = 'Something went wrong';
                }
            }
            }

            
            
            return response()->json(['status' => $status,'message' => $message, 'error' => (object)$errors,  'oData' => (object)$o_data]);    
                
        }   
        
      
    }


    private function unsetPaginationData($data)
    {

        $data['is_next'] = ($data['next_page_url']) ? true : false;
        $data['next_page'] = $data['current_page'] + 1;
        unset($data['links']);
        unset($data['first_page_url']);
        unset($data['last_page']);
        unset($data['last_page_url']);
        unset($data['next_page_url']);
        unset($data['path']);
        unset($data['per_page']);
        unset($data['prev_page_url']);
        unset($data['to']);
        unset($data['from']);
        unset($data['from']);
        unset($data['current_page']);
        return $data;
    }


    function cms($type)
    {

        if ($type == "about_us") {
            $id = 5;
        } elseif ($type == "privacy_policy") {
            $id = 6;
        } elseif ($type == "terms_conditions") {
            $id = 7;
        } elseif ($type == "faq") {
            $id = 0;
        } else {
            $id = 8;
        }

        if (!$id) {
            $data = \App\Models\Faq::select('title_en as title', 'desc_en as description')->where('status', 1)->orderBy('id', 'desc')->get();
        } else {

            $data = Article::select('title_en as title', 'desc_en as description')
                    ->join('article_type','article_type.article_type_id','articles.article_type_id')
                    ->where('id', $id)->first();
        }
        return response()->json([
            'status' => "1",
            'message' => 'Data fetched successfully',
            'oData' => $data,
            'errors' => (object)[]
        ], 200);
    }
    function cms_page(Request $request)
    {

        
        $uid = $request->uid;
       
      
        $data = Article::select('title_en as title', 'desc_en as description')
                    ->join('article_type','article_type.article_type_id','articles.article_type_id')
                    ->where('article_type.article_type_uid', $uid)->first();
                    
        return response()->json([
            'status' => "1",
            'message' => 'Data fetched successfully',
            'oData' => $data,
            'errors' => (object)[]
        ], 200);
    }

    public function submit_contact(Request $request)
    {

        $validator = Validator::make(
            $request->all(),
            [
                'full_name' => 'required',
                'email' => 'required',
                'mobile' => 'required',
                'subject' => 'required',
                'message' => 'required',
            ],
            [
                'number.required' => 'Phone number is required.',
            ]
        );

        if ($validator->fails()) {
            $status = "0";
            $message = "Validation error occured";
            $errors = $validator->messages();
            return response()->json(['result' => false, 'Message' => 'Something went wrong', 'errors' => (object)$errors]);
        }

        $contact_us = new ContactUsQueries();
        $contact_us->full_name = $request->full_name;
        $contact_us->email = $request->email;
        $contact_us->mobile = $request->mobile;
        $contact_us->subject = $request->subject;
        $contact_us->message = $request->message;
        $res = $contact_us->save();
        if ($contact_us->save()) {
            return response()->json([
                'status' => "1",
                'message' => 'Query submited Successfully',
                'oData' => $contact_us,
                'errors' => (object)[]
            ], 200);
        }
        return response()->json([
            'status' => "0",
            'message' => 'Unable to submit contact form.',
            'oData' => (object)[],
            'errors' => (object)[]
        ], 200);
    }

    function check_access_token($access_token, $user_id)
    {
        return true;
        if (isset($access_token) && $access_token != "") {

            $current_user  = Users::where('access_token', $access_token)->first();
            if ($current_user) {
                if ($current_user->id == $user_id) {
                    return true;
                }
            }
        }
        $message = "Session Expired.";
        echo json_encode(['status' => 0, 'message' => $message, 'errors' => (object)[], 'oData' => (object)[]]);
        die();
    }

    public function joinContest(Request $request)

    {
        $status = "0";
        $message = "";
        $o_data = [];
        $errors = [];
        $validator = Validator::make(
            $request->all(),
            [
                'contest_id' => 'required',                
                'access_token' => 'required',
            ]
        );

        if ($validator->fails()) {
            $status = "0";
            $message = "Validation error occured";
            $errors = $validator->messages();
            
        } else { 
            $userData = getUserData($request); 
            $check_exist = \App\Models\ContestJoin::where('user_id',$userData->id)->where('contest_id',$request->contest_id)->count();
            $contestDetails = \App\Models\Contest::find($request->contest_id);
            $started = $contestDetails->start_date.$contestDetails->start_time;
            if($userData->points >= 10) {  
                if($contestDetails->contest_status == 2) {
                   $message = 'Contest already completed';  
                } else
                if($check_exist == 0 ) {
                    $joinObj = new \App\Models\ContestJoin();
                    $joinObj->user_id = $userData->id;
                    $joinObj->contest_id = $request->contest_id;
                    $joinObj->created_at = date('Y-m-d H:i:s');
                    $joinObj->save();
                    $user = \App\Models\Users::find($userData->id);
                    $user->points = $user->points- config('global.reduce_point_contest_join');
                    $user->save();
                    $status= "1";
                    $message = trans('custom.join_success'); 
                    $o_data =  $contestDetails;  
 
                } else {
                    $message = trans('custom.already_joined'); 
                }
            } else {
                 $message = trans('custom.minimum_point_join');
                
                
            }

        }
        return response()->json(['status' => $status,'message' => $message, 'error' => (object)$errors,  'oData' => (object)$o_data]);       
        
      
    }

    public function payment_methods(Request $request)
    {
        $status = "1";
        $message = "";
        $o_data = [];
        $errors = [];
        $paymentMthods =  \App\Models\PaymentMethods::where('status',1)->orderBy('id','desc')->get();
        $current_user  = getUserDetails($request);
        $o_data['list'] =   $paymentMthods;
        $o_data['wallet'] = $current_user ? $current_user->wallet :'0';
        $o_data['points'] = $current_user ? $current_user->points:'0';
        $o_data['total_earning'] = $current_user ?$current_user->total_earning:'0';
        $o_data = convert_all_elements_to_string($o_data);
        return response()->json(['status' => $status,'message' => $message, 'error' => (object)$errors,  'oData' => (object)$o_data]);       
    }

    

}
