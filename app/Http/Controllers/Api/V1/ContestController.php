<?php

namespace App\Http\Controllers\Api\V1;

use App\Http\Resources\V1\UserCollection;
use App\User;
use Illuminate\Http\Request;
use Lcobucci\JWT\Parser;
use Validator;
use App\Models\Users;
use App\Models\Contest;
use Hash;
use DB,App,DateTime,DateTimeZone;
use Kreait\Firebase\Database;

class ContestController extends Controller
{
    public function __construct(Database $database)
    {

        $this->database = $database;
        $lang = App::getLocale();
        if(isset($request->lang)) {
            App::setLocale($request->lang);

        }
    }
    public function correct_ur_answer(Request $request)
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
                'access_token' => 'required',
            ]
        );

        if ($validator->fails()) {
            $status = "0";
            $msg = setValidationMesages($validator);
            $message = $msg['message'];
            $errors = $msg['errors'];

        } else {
            $User  = getUserDetails($request);
            $contest_id   = $request->contest_id;
            $round_id   = $request->round_id;
            if($User->points >= 5 ) {
                $contestRoundDetails = \App\Models\ContestRounds::where('contest_id',$contest_id)->where('round_id',$round_id)->get()->first();
                if($contestRoundDetails !=null) {
                    $alreadyUsed = \App\Models\ContestResult::where('contest_id',$contest_id)->where('user_id',$User->id)->where('requested_help',1)->count();
                    if($alreadyUsed == 0 ) {
                        $alreadyEnabled = \App\Models\ContestResult::where('contest_id',$contest_id)->where('user_id',$User->user_id)->where('round_id',$request->round_id)->get()->first();

                        if($alreadyEnabled !=null ) {
                            $status = "1";
                            $result =  \App\Models\ContestResult::find($alreadyEnabled->id);
                            $result->requested_help     =   1;
                            $result->points             =   1;
                            if($result->save()){
                                $User = \App\Models\Users::find($User->id);
                                $User->points = $User->points- config('global.reduce_point');
                                $User->save();
                                exec("php ".base_path()."/artisan contest:update ".$contest_id." ".$round_id ." winners_update > /dev/null 2>&1 & ");

                                $this->database->getReference('contestDetail/'.$contest_id.'/user_predictions/'.$User->id.'/'.$round_id)
                                                        ->update(['prediction'=>$alreadyEnabled->result,
                                                                'corrected_answer'=>"1"
                                                        ]);

                                $status = "1";
                                $message = "Wrong selection correction applied";
                            } else {
                                $status = "0";
                                $message = "Something went wrong";
                            }

                        } else {
                        	$message = "Invalid request";

                        }
                    } else {
                            $message = "Already used in this contest";
                    }
                } else {
                    $message = "Invalid Contest";
                }
            } else {
                $message = "Minimum ".config('global.reduce_point')." points required";
            }
        }
        return response()->json(['status' => $status,'message' => $message, 'error' => (object)$errors,  'oData' => (object)$o_data]);
    }

    public function contest_history(Request $request)
    {
        $status = "1";
        $message = "";
        $o_data = [];
        $errors = [];
        $User = getUserData($request);
        $user_id = $User->id;
        $joinedContest = \App\Models\ContestJoin::select('contests.id','contests.name','contests.banner_image','contest_winners.points','contest_winners.winner_position','contest_winners.amount','contest_winners.won_amount','contests.start_date','contests.start_time','contests.completed_video')->where('contest_joined.user_id',$user_id)->leftjoin('contest_winners', function($join) use($user_id)
                                     {
                                       $join->on('contest_winners.contest_id', '=', 'contest_joined.contest_id');
                                       $join->where('contest_winners.user_id', '=', $user_id);

                                     })->join('contests','contests.id','contest_joined.contest_id')
                                      ->orderBy('contests.start_date','desc')->orderBy('id','desc');
        if(isset($request->limit)) {
            $request->page = $request->page ? $request->page : 1;
            $start  = ($request->page - 1)*$request->limit;
            $joinedContest = $joinedContest ->limit($request->limit)->skip($start);
        }
        $joinedContest = $joinedContest ->get();
        foreach ($joinedContest as $key => $value) {
            $value->banner_image = get_uploaded_image_url($value->banner_image,'contest_image_upload_dir','placeholder.png');
            $value->points = (int)$value->points;
            $value->winner_position = (int)$value->winner_position;
            $value->amount = (float)$value->amount;
            $value->won_amount = (float)$value->won_amount;
            if($value->winner_position > 0 ) {
                $value->text = "Winner";
            } else {
                //$value->text = "Good luck next time";
                $value->text = "";
            }
        }
        $o_data['list'] = convert_all_elements_to_string($joinedContest);

        return response()->json(['status' => $status,'message' => $message, 'error' => (object)$errors,  'oData' => (object)$o_data]);
    }

    public function list(Request $request)
    {
        $data['points'] =0;
        $data['balance'] =0;
        $User  = getUserDetails($request);
        $userid = 0;
        if($User !=null) {
            $userid = $User->user_id;
        }
        if($User !=null) {
            //
            $data['points'] =$User->points;
            $data['balance'] =$User->wallet;
            $data['wrong_selection_enabled'] =$User->wrong_selection_enabled;
            $data['request_wrong_selection_enable'] ='0';

        }
        $data['contests'] = Contest::select('contests.*',DB::raw("(select coalesce(count(id),0) from contest_joined where contest_id=contests.id  and user_id=$userid) as joined"))->where('status', 1)->whereDate('start_date','>=',date('Y-m-d'))->with(['country'=>function($q){
                            $q->select('country_id','country_name','timezone');
                        },'rounds'=>function($q){
                            $q->orderBy('round_id','asc');
                        }])->where('contest_status','!=',2)->where('status',1)->orderBy('start_date','asc')->get()->toArray();       

       
        $request->user_timezone = $request->user_timezone??'Asia/Dubai';
        foreach ($data['contests'] as $key => $value) {
            $data['contests'][$key]['starts_in'] = find_end_in($value['uae_starttime']);
            $date = changeTimeZone($value['start_date']." ".$value['start_time'],$value['country']['timezone'],$request->user_timezone); //echo $date;
            $data['contests'][$key]['start_date'] = date('Y-m-d',strtotime($date));
            $data['contests'][$key]['start_time'] = date('H:i:s',strtotime($date));
            
           
        }
        $data['contact'] = \App\Models\ContactUsSetting::select('facebook','instagram','linkedin','twitter','youtube','twitch','tiktok','snabchat')->first();
        $data   =   convert_all_elements_to_string($data);
        return response()->json([
            'status' => "1",
            'message' => 'Data fetched successfully',
            'oData' => (object)$data,
            'errors' => (object)[]
        ], 200);
    }

    public function contest_details(Request $request)
    {
        $status = "0";
        $message = "";
        $o_data = [];
        $errors = [];
        $validator = Validator::make(
            $request->all(),
            [
                'contest_id' => 'required',
            ],
            [
                'contest_id.required' => 'Contest ID is required.',
            ]
        );

        if ($validator->fails()) {
            $status = "0";
            $msg = setValidationMesages($validator);
            $message = $msg['message'];
            $errors = $msg['errors'];

        } else {
            $userid = 0;
            $User  = getUserDetails($request);
            if($User !=null) {
                $userid = $User->user_id;
            }
            $request->user_timezone = $request->user_timezone??'Asia/Dubai';
            $data['contests'] = Contest::select('contests.id as contest_id','name','contest_type','live_link','start_date','start_time','description','contests.location','contests.latitude','contests.longitude','banner_image','instagram_link','twitter_link','company.logo','facebook_link','youtube_link','website_link','instagram_icon','twitter_icon','facebook_icon','youtube_icon','website_icon','first_prize','second_prize','third_prize','uae_starttime','contests.country_id',DB::raw("(select coalesce(count(id),0) from contest_joined where contest_id=contests.id  and user_id=$userid) as joined"))->where('status', 1)->where('contests.id',$request->contest_id)->with(['country'=>function($q){
                            $q->select('country_id','country_name','timezone');
                        }])->join('company','company.id','contests.company_id')->with('rounds')->first();
            if($data['contests'] !=null)  {
                $data['contests'] = $data['contests'] ->toArray();
            }
            $data['contests']['starts_in'] = find_end_in($data['contests']['uae_starttime']);
            $date = changeTimeZone($data['contests']['start_date']." ".$data['contests']['start_time'],$data['contests']['country']['timezone'],$request->user_timezone); //echo $date;
            $data['contests']['start_date'] = date('Y-m-d',strtotime($date));
            $data['contests']['start_time'] = date('H:i:s',strtotime($date));

            if(strtotime(date('Y-m-d H:i:s')) <= strtotime(date('Y-m-d H:i:s',strtotime($data['contests']['uae_starttime']))) ) {
                $data['contests']['is_live'] = "0";
            }else{
                $data['contests']['is_live'] = "1";
            }
            $data['contests']['logo'] = get_uploaded_image_url($data['contests']['logo'],'company_image_upload_dir','user.webp');
            $data['contests']['start_date'] = date('d M Y',strtotime($data['contests']['start_date']));
            $data['contests']['start_time'] = date('h:i A',strtotime($data['contests']['start_time']));
            $data['contests']['rounds']= \App\Models\ContestRounds::select('id','round_id','ads','start','result','file_type','file_name')->where('contest_id',$request->contest_id)->orderBy('round_id','asc')->get();
            if($data['contests']['rounds'] ->count() > 0 ) {
                foreach ($data['contests']['rounds'] as $key => $value) {
                    if($value->file_type != 'link') {
                        $value->ads = "";
                        $value->file_name = get_uploaded_image_url($value->file_name,'contest_image_upload_dir');
                    }
                }
            } else {
                $data['contests']['rounds'] = [];
            }
            $data['contests']['contest_duration_seconds'] =  \App\Models\ContactUsSetting::first();
            $data['contests']['contest_duration_seconds'] = $data['contests']['contest_duration_seconds'] ->round_duration;
            $data['contests']['share_url']= url("contest_detail/".$request->contest_id);
            $o_data = convert_all_elements_to_string($data['contests']);
            $status = "1";
            $message = "success";
        }

        return response()->json(['status' => $status,'message' => $message, 'error' => (object)$errors,  'oData' => (object)$o_data]);


    }

    public function joinToLive(Request $request)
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
            $msg = setValidationMesages($validator);
            $message = $msg['message'];
            $errors = $msg['errors'];

        } else {
            $userData = getUserData($request);
            $contestDetails = \App\Models\Contest::find($request->contest_id);
            $check_exist = \App\Models\ContestJoin::where('user_id',$userData->id)->where('contest_id',$request->contest_id)->first();
            if($contestDetails->contest_status == 2) {
                $message = "Contest already compelted";
            } else if($contestDetails->contest_status == 0) {
                $message = "Contest not yet started";
            }
            else if($check_exist == null ) {
                $joinObj = new \App\Models\ContestJoin();
                $joinObj->user_id = $userData->id;
                $joinObj->contest_id = $request->contest_id;
                $joinObj->created_at = date('Y-m-d H:i:s');
                $joinObj->joined_live = 0;
                $joinObj->save();
                $status = "1";
            } else if($check_exist ->joined_live == 0 ) {
                $joinObj = \App\Models\ContestJoin::find($check_exist->id);
                $joinObj->joined_live = 1;
                $joinObj->save();
                $status = "1";
            } else {
                $status = "2";
                $message = "Already joined to live";
            }
            if( $status == 1) {

                $message = "Joined to live successfully";
                $o_data =  $contestDetails;
            }



        }
        return response()->json(['status' => $status,'message' => $message, 'error' => (object)$errors,  'oData' => (object)$o_data]);


    }
    public function getPoints(Request $request)
    {
        $status = "1";
        $message = "";
        $o_data = [];
        $errors = [];
        $userData = getUserData($request);
         $o_data['list'] = \App\Models\GetPoints::where('points_earn_videos.status',1)
            ->whereNotIn('id',\App\Models\EarnedPoints::where('user_id',$userData->id)
            ->select('video_id'))
            ->limit(1)->get();
        
       
            
        if($o_data['list']->count() == 0 ){

           $o_data['list'] = \App\Models\GetPoints::where('points_earn_videos.status',1)
            ->whereIn('id',\App\Models\EarnedPoints::where('user_id',$userData->id)->orderBy('counter','asc')->limit(1)->select('video_id'))
            ->limit(1)->get();
        }

        return response()->json(['status' => $status,'message' => $message, 'error' => (object)$errors,  'oData' => (object)$o_data]);

    }

    public function earn_point(Request $request)
    {
        $status     = "0";
        $message    = "";
        $o_data     = [];
        $errors     = [];
        $validator = Validator::make(
            $request->all(),
            [
                'video_id' => 'required',

            ]
        );

        if ($validator->fails()) {
            $status = "0";
            $msg = setValidationMesages($validator);
            $message = $msg['message'];
            $errors = $msg['errors'];

        } else {
            $userData = getUserData($request);
            $checkExist = \App\Models\EarnedPoints::where('video_id',$request->video_id)->where('user_id',$userData->id)
            ->get()->first();
            $pointObj   = \App\Models\GetPoints::find($request->video_id);
            
            if($checkExist == null) {
                $obj = new \App\Models\EarnedPoints();
                $obj->user_id  = $userData->id;
                $obj->video_id  = $request->video_id;
                $obj->point_earned  = $pointObj->point;
            } else {
                $obj =  \App\Models\EarnedPoints::find($checkExist->id);
                $obj->counter = $obj->counter+1;
            }

            $userData = \App\Models\Users::find($userData->id);
            $userData->points = $userData->points+$pointObj->point;

            if($userData->save()) {

                $obj->save();
               // $o_data     = $obj;
                $status= "1";
                $message = "Point earned from video  successfully";
            } else {
                $message = "Something went wrong";
            }


        }
        return response()->json(['status' => $status,'message' => $message, 'error' => (object)$errors,  'oData' => (object)$o_data]);
    }

    public function eligleForWrongSelectionCorrection(Request $request)
    {
        $status     = "0";
        $message    = "Failed";
        $o_data     = [];
        $errors     = [];
        $validator = Validator::make(
            $request->all(),
            [
                'contest_id' => 'required',
                'round_id' => 'required',

            ]
        );

        if ($validator->fails()) {
            $status = "0";
            $msg = setValidationMesages($validator);
            $message = $msg['message'];
            $errors = $msg['errors'];

        } else {
            $User = getUserData($request);
            $alreadyUsed = \App\Models\ContestResult::where('contest_id',$request->contest_id)->where('user_id',$User->id)->where('requested_help',1)->count();
             $alreadyEnabled = \App\Models\ContestResult::where('contest_id',$request->contest_id)->where('user_id',$User->id)->where('round_id',$request->round_id)->get();

            if($User->points >= 5 && $User->wrong_selection_enabled =="1" &&  $alreadyUsed == 0 && $alreadyEnabled->count() > 0  ) {
                $status     = "1";
                $message ="You can enable wrong selection correction";
            }
        }
        return response()->json(['status' => $status,'message' => $message, 'error' => (object)$errors,  'oData' => (object)$o_data]);
    }

    public function ContestLiveDetails(Request $request)
    {
        $status     = "1";
        $message    = "";
        $o_data     = [];
        $errors     = [];
        $validator = Validator::make(
            $request->all(),
            [
                'contest_id' => 'required'


            ]
        );

        if ($validator->fails()) {
            $status = "0";
            $msg = setValidationMesages($validator);
            $message = $msg['message'];
            $errors = $msg['errors'];

        } else {
            $User = getUserData($request);
            $uid = $User->id;

            $o_data['rounds'] = \App\Models\Contest::join('contest_rounds','contest_rounds.contest_id','contests.id')
                          ->where('contests.id',$request->contest_id)
                             ->orderBy('contest_rounds.round_id','asc')
                            ->select(['contest_rounds.round_id','contest_rounds.start','contest_rounds.play','contest_rounds.result'
                                ,DB::raw("(select user_prediction from contest_result where contest_id=contests.id  and user_id=$uid and round_id=contest_rounds.round_id) as user_prediction")
                                 ,DB::raw("(select requested_help from contest_result where contest_id=contests.id  and user_id=$uid and round_id=contest_rounds.round_id) as requested_help")
                        ])->get();

            $o_data['rounds']    = convert_all_elements_to_string($o_data['rounds']);
            $o_data['total_points']    =  \App\Models\ContestResult::where(['user_id'=>$uid,'points'=>1,'contest_id'=>$request->contest_id])->count();



        }
        return response()->json(['status' => $status,'message' => $message, 'error' => (object)$errors,  'oData' => (object)$o_data]);
    }
}
