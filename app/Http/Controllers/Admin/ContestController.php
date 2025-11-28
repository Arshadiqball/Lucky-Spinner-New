<?php

namespace App\Http\Controllers\Admin;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;
use App\Models\Contest;
use App\Models\Users;
use App\Models\ContestRounds;
use App\Models\ContestWinner;
use Kreait\Firebase\Database;
use DB;
use Validator;
use FFMpeg;
use FFMpeg\Coordinate\TimeCode;
use FFMpeg\Coordinate\Dimension;

class ContestController extends Controller
{
    public function _construct(Database $database)
    {
        parent::__construct();
        $this->database = $database;

    }

    public function index(Request $request)
    { 
         
        $contest = Contest::where('status','!=',2)->orderBy('id', 'desc')->with('company');
        if(isset($request->contest_status) && $request->contest_status !='999') {
            if($request->contest_status ==3) {
                $contest = $contest ->where('contest_time','>',date('Y-m-d H:i:s'));
            } else if($request->contest_status ==0) {
                $contest = $contest ->where('contest_time','<',date('Y-m-d H:i:s'))->where('contest_status',$request->contest_status);
            } else {
                $contest = $contest ->where('contest_status',$request->contest_status);
            }
        }
        if(isset($request->contest_type) && $request->contest_type !='999') {
          $contest = $contest ->where('contest_type',$request->contest_type);
        }
        if(isset($request->status) && $request->status !='999') {
          $contest = $contest ->where('status',$request->status);
        }
        if(isset($request->start_date) && $request->start_date !='') {
          $contest = $contest ->where('start_date',date('Y-m-d',strtotime($request->start_date)));
        }
        $contest = $contest ->get();
        return view('admin.contest.index', compact('contest'));
    }

    public function create(Request $request)
    {
        $page_title = "Add New contest";
        $contest = new contest();
        $contest_rounds = [];
        $companies = \App\Models\Company::where('deleted',0)->where('active',1)->get();
        $country  = DB::table('country')->where(['country_status' => 1])->get();
        return view('admin.contest.form', compact('page_title', 'contest','contest_rounds','companies','country'));
    }
    public function edit(Request $request, $id)
    {
        $page_title = "Update contest";
        $contest = Contest::where("id", $id)->first();
        $country  = DB::table('country')->where(['country_status' => 1])->get();
        $contest_rounds = ContestRounds::where("contest_id", $id)->orderBy('id','ASC')->get();
        $companies = \App\Models\Company::where('deleted',0)->get();
        return view('admin.contest.form', compact('page_title', 'contest','contest_rounds','companies','country'));
    }

     public function details(Request $request, $id)
    {
        $page_title = "Details";
        $contest = Contest::where("id", $id)->first();
        $contest_rounds = ContestRounds::where("contest_id", $id)->orderBy('id','ASC')->get();
        return view('admin.contest.contest_details', compact('page_title', 'contest','contest_rounds'));
    }

     public function round_results(Request $request, $id)
    {
        $page_title = "Round Results";
        $contest = ContestRounds::where("id", $id)->first();
        $contest_rounds = DB::table('contest_result')->select('name','contest_result.points','contest_result.requested_help')->join('users as u','u.id','=','contest_result.user_id')->where(["round_id"=> $contest->round_id,'contest_id'=>$contest->contest_id])->orderBy('points','DESC')->get();

        return view('admin.contest.round_results', compact('page_title', 'contest','contest_rounds'));
    }
    //   public function winners(Request $request, $id)
    // {



    //     $page_title = "Winners";
    //     $result = null;
    //     $winners = null;
    //     $roundscompleted = \App\Models\ContestRounds::where('contest_id',$id)->where('result','!=',NULL)->where('start',1)->count();

    //     $contest = DB::table('contest_winners')->join('users as u','u.id','=','contest_winners.user_id')->leftJoin('country', 'country.country_dial_code', '=', 'u.dial_code')->select(['name','country.country_name','u.*','contest_winners.points','winner_position','contest_winners.amount',DB::raw('(select coalesce(count(requested_help),0)  from contest_result where contest_id = '.$id.' and user_id=u.id and requested_help=1) as wrong_enabled')])->where("contest_id", $id)->orderBy('winner_position','ASC')->get();
    //     if(empty($contest->count())) {
    //       $result = \App\Models\ContestResult::join('users','contest_result.user_id','users.id')->select('contest_result.user_id','users.name','contest_result.contest_id',DB::raw('SUM(contest_result.points) as points'),DB::raw('(select coalesce(count(requested_help),0)  from contest_result where contest_id = '.$id.' and user_id=users.id and requested_help=1) as wrong_enabled'))->where(['contest_result.contest_id'=>$id])->groupBy(['contest_result.user_id','users.id','contest_result.contest_id'])->orderBy('points','DESC')->get();

         


    //     } else {
    //       $winners = \App\Models\ContestWinner::select('winner_position',DB::raw('count(user_id) as count'),'amount','points')->where("contest_id", $id)
    //                     ->groupBy(['winner_position','amount','points'])
    //                     ->orderBy('winner_position','asc')
    //                     ->get();

    //       }
    //     return view('admin.contest.winners', compact('page_title', 'contest','result','roundscompleted','winners'));
    // }

    public function winners(Request $request, $id)
    {
        $page_title = "Winners";
        $result = null;
        $winners = null;

        $roundscompleted = \App\Models\ContestRounds::where('contest_id', $id)
            ->whereNotNull('result')
            ->where('start', 1)
            ->count();

        // Check if winners are already declared
        $winnerDetails = DB::table('contest_winners')
            ->join('users as u', 'u.id', '=', 'contest_winners.user_id')
            ->leftJoin('country', 'country.country_dial_code', '=', 'u.dial_code')
            ->select([
                'u.id as user_id',
                'u.name',
                'u.*',
                'u.email',
                'u.dial_code',
                'u.phone_number',
                'u.gender',
                'u.birthday',
                'u.device_type',
                'country.country_name',
                'contest_winners.points',
                'contest_winners.winner_position',
                'contest_winners.amount',
                'contest_winners.won_amount',
                DB::raw('(SELECT COALESCE(COUNT(requested_help), 0) FROM contest_result WHERE contest_id = '.$id.' AND user_id = u.id AND requested_help = 1) AS wrong_enabled')
            ])
            ->where("contest_winners.contest_id", $id)
            ->orderBy('contest_winners.winner_position', 'ASC')
            ->get();

        if ($winnerDetails->isEmpty()) {
            // If no declared winners, calculate from contest_result
            $result = \App\Models\ContestResult::join('users', 'contest_result.user_id', '=', 'users.id')
                ->leftJoin('country', 'country.country_dial_code', '=', 'users.dial_code')
                ->select([
                    'contest_result.user_id',
                    'users.name',
                    'users.email',
                    'users.*',
                    'users.dial_code',
                    'users.phone_number',
                    'users.gender',
                    'users.birthday',
                    'users.device_type',
                    'country.country_name',
                    'contest_result.contest_id',
                    DB::raw('SUM(contest_result.points) as points'),
                    DB::raw('(SELECT COALESCE(COUNT(requested_help), 0) FROM contest_result WHERE contest_id = '.$id.' AND user_id = users.id AND requested_help = 1) AS wrong_enabled')
                ])
                ->where('contest_result.contest_id', $id)
                ->groupBy([
                    'contest_result.user_id',
                    'users.id',
                    'users.name',
                    'users.email',
                    'users.dial_code',
                    'users.phone_number',
                    'users.gender',
                    'users.birthday',
                    'users.device_type',
                    'country.country_name',
                    'contest_result.contest_id'
                ])                
                ->orderByRaw('SUM(contest_result.points) DESC')
                ->get();
        } else {
            $winners = \App\Models\ContestWinner::select(
                    'winner_position',
                    DB::raw('COUNT(user_id) as count'),
                    'amount',
                    'points'
                )
                ->where("contest_id", $id)
                ->groupBy(['winner_position', 'amount', 'points'])
                ->orderBy('winner_position', 'asc')
                ->get();
        }

        return view('admin.contest.winners', compact('page_title', 'winnerDetails', 'result', 'roundscompleted', 'winners'));
    }


    public function save(Request $request)
    {

     $rules  = [
              'name' => 'required|max:255',
           'first_prize' => 'required',
           'live_link' => 'required',
           'second_prize' => 'required',
           'third_prize' => 'required',
           'start_date' => 'required|date',
           'start_time' => 'required',
           'ads' => 'required',
           'company_id'=>'required',
           'description'=>'required',
           'banner_image'=>'dimensions:width=512,height=512',

            'file_name.*'    => function ($attribute, $value, $fail) {
                $is_image = Validator::make(
                    ['upload' => $value],
                    ['upload' => 'image']
                )->passes();

                $is_video = Validator::make(
                    ['upload' => $value],
                    ['upload' => 'mimetypes:video/avi,video/mpeg,video/quicktime,video/mp4,application/x-mpegURL']
                )->passes();

                if (!$is_video && !$is_image) {
                    // $fail(':attribute must be image or video.');
                    $fail('File must be video or image');
                }

                /*if ($is_video) {
                    $validator = Validator::make(
                        ['upload' => $value],
                        ['upload' => "duration_min:1|duration_max:10"]
                    );
                    if ($validator->fails()) {
                        // $fail(":attribute must be 10 megabytes or less.");
                        $fail(trans('Allowed maximum 10 seconds video'));
                    } else {

                    }
                } else {

                }*/

                if ($is_image) {
                    $validator = Validator::make(
                        ['image' => $value],
                        ['image' => "max:10240"]
                    );
                    if ($validator->fails()) {

                        $fail('Upload maximum 10 MB image');
                    }
                }
            }
      ];

     $validator = Validator::make($request->all(),$rules );

      if ($validator->fails()) {
          $status = "0";
          $message = "Validation error occured";
          $errors = $validator->messages();
          $msg = setValidationMesages($validator);
          $message = $msg['message'];
          $errors = $msg['errors'];
          return response()->json(['success' => false, 'message' => $message,'errors'=>$errors]);
      } else {
        $checkContestExist = \App\Models\Contest::where('company_id',$request->company_id)->where('start_date',date('Y-m-d',strtotime($request->start_date)))->where('start_time',$request->start_time);
        if ($request->id != null) {
            $checkContestExist = $checkContestExist ->where('id','!=',$request->id);
        }
        $checkContestExist = $checkContestExist ->first();
        if($checkContestExist !=null) {
            $status = "0";
            $message = "Contest added for the same time ";  
            $errors['company_id'] = "Contest added for the same time in this company";
            return response()->json(['success' => false, 'message' => $message,'errors'=>$errors]);die();
        } else {
        $file_name = ($request->file_name);
        $file_type = $request->cfile_type;
        $ads = ($request->ads);
        foreach($file_type as $key=> $row){
            if($row != 'link') {
                if(isset($file_name) && !empty($file_name) && array_key_exists($key, $file_name)) {
                    $response = image_save($file_name[$key], config('global.contest_image_upload_dir'));
                    if ($response['status']) {
                        $rounds[$key]['file_name'] = $response['link'];
                        $duration_in_seconds = getDurationSeconds(get_uploaded_image_url($response['link'],'contest_image_upload_dir'));
                        if($duration_in_seconds > 10) {
                          //  return response()->json(['success' => false, 'message' => 'Video must be of maximum 10 second duration']); die();
                        }
                    }
                }
            }
            else {
                $duration_in_seconds = getYoutubeVideoDuration($ads[$key]);
                if($duration_in_seconds > 10) {
                   // return response()->json(['success' => false, 'message' => 'Video must be of maximum 10 second duration']); die();
                }
            }
        }
        if ($request->id != null) {
            $contest = Contest::find($request->id);
            if( date('Y-m-d H:i:s',strtotime("$contest->start_date $contest->start_time"))<date('Y-m-d H:i:s')){
                return response()->json(['success' => false, 'message' => 'No Updation allowed, Contest started or expired']);
             }

        } else {
            $contest = new Contest();
            $contest->contest_ref = generateContestRef();
        }
        // dd($contest->uae_starttime);
        $request->live_link= str_replace('/watch?v=','/embed/',$request->live_link);
        $contest->name     = $request->name;
        $contest->live_link = $request->live_link;
        $contest->description = $request->description;
        $contest->start_date = date('Y-m-d',strtotime($request->start_date));
        $contest->start_time = $request->start_time;
        $contest->contest_time = date('Y-m-d H:i:s',strtotime($contest->start_date.$request->start_time));

        $country = \App\Models\Country::find($request->country_id);
        $source = $country->timezone ??'Asia/Dubai';
        $dest = config('global.default_timezone');
        $contest->uae_starttime = changeTimeZone($contest->contest_time,$source,'');
        $contest->live_notified = 0;
        // dd($contest->uae_starttime);
        $contest->first_prize = $request->first_prize;
        $contest->second_prize = $request->second_prize;
        $contest->third_prize = $request->third_prize;
        $contest->country_id = $request->country_id;
        $contest->location = $request->txt_location;
        $contest->latitude = $request->latitude;
        $contest->longitude = $request->longitude;
        $contest->contest_type = (int)$request->contest_type;

        $contest->instagram_link = $request->instagram_link;
        $contest->twitter_link = $request->twitter_link;
        $contest->facebook_link = $request->facebook_link;
        $contest->youtube_link = $request->youtube_link;
        $contest->website_link = $request->website_link;
        if ($request->file("instagram_icon")) {
            $response = image_save($request->file("instagram_icon"), config('global.social_image_upload_dir'));
            if ($response['status']) {
                $contest->instagram_icon     = $response['link'];
            }
        }
        if ($request->file("twitter_icon")) {
            $response = image_save($request->file("twitter_icon"), config('global.social_image_upload_dir'));
            if ($response['status']) {
                $contest->twitter_icon     = $response['link'];
            }
        }
        if ($request->file("facebook_icon")) {
            $response = image_save($request->file("facebook_icon"), config('global.social_image_upload_dir'));
            if ($response['status']) {
                $contest->facebook_icon     = $response['link'];
            }
        }
        if ($request->file("youtube_icon")) {
            $response = image_save($request->file("youtube_icon"), config('global.social_image_upload_dir'));
            if ($response['status']) {
                $contest->youtube_icon     = $response['link'];
            }
        }
        if ($request->file("website_icon")) {
            $response = image_save($request->file("website_icon"), config('global.social_image_upload_dir'));
            if ($response['status']) {
                $contest->website_icon     = $response['link'];
            }
        }


        $contest->status     = $request->status == 1 ? 1 : 0;
        $contest->company_id = $request->company_id;
         if ($request->file("banner_image")) {
            $response = image_save($request->file("banner_image"), config('global.contest_image_upload_dir'));
            if ($response['status']) {
                $contest->banner_image     = $response['link'];
            }
        }
        $contest->save();
        $rounds=[];
        exec("php ".base_path()."/artisan contest:create ".$contest->id." > /dev/null 2>&1 & ");
        if ($request->id != null) {
        } else {
           // exec("php ".base_path()."/artisan contest:new ".$contest->id." > /dev/null 2>&1 & ");
        }
        if(!empty($request->ads)){

             $ads = ($request->ads);
             $file_type = ($request->cfile_type);
             $file_name = ($request->file_name);
             $ids = $request->ids;
             ContestRounds::whereNotIn('id',$ids)->where('contest_id',$contest->id)->delete();
             $sl = 0;
            foreach($file_type as $key=> $row){
                $rounds[$key]['ads']= "";
                if($row == 'link') {
                     $rounds[$key]['file_name']= "";
                 } else {
                    $rounds[$key]['ads']= "";
                 }

                if(isset($ads) && !empty($ads) && array_key_exists($key, $ads)) {
                    $rw= str_replace('/watch?v=','/embed/',$ads[$key]);
                    $rounds[$key]['ads']=$rw;
                }
                if(isset($file_name) && !empty($file_name) && array_key_exists($key, $file_name)) {
                    $response = image_save($file_name[$key], config('global.contest_image_upload_dir'));
                    if ($response['status']) {
                        $rounds[$key]['file_name'] = $response['link'];
                    }
                }
                $rounds[$key]['file_type']=$row;

                $rounds[$key]['contest_id']= $contest->id;
                $rounds[$key]['round_id']= $sl+1;
                if(array_key_exists($key, $ids) &&$ids[$key] > 0  ) {
                    contestRounds::where('id',$ids[$key])->update($rounds[$key]);
                } else {
                    contestRounds::insert($rounds[$key]);
                }

                $sl++;
            }


        }
            }
    }

     return response()->json(['success' => true, 'message' => 'Record has been saved successfully']);
    }

    public function delete(Request $request)
    {
        $record = Contest::find($request->id);
        if ($record) {
            //  if($record->contest_status > 0){
            //       return response()->json(['success' => false, 'message' => 'Updation failed, Contest started or expired']);
            //  }
            $record->delete();
            return response()->json(['success' => true, 'message' => "Record has been delete successfully"]);
        }
        return response()->json(['success' => false, 'message' => "Something went wrong."]);
    }
    

      public function start_round(Request $request)
    {

        $res = ContestRounds::find($request->id);
        $contestDet = \App\Models\Contest::find($request->contest_id);
        $contestDet->current_round_id = $res->round_id;
        $contestDet->timer = gmdate('Y-m-d H:i:s');
        $contestDet->save();
        if($contestDet->contest_status == 0 ) {
            exec("php ".base_path()."/artisan contest:started ".$request->contest_id." > /dev/null 2>&1 & ");
            exec("php ".base_path()."/artisan contest:update ".$request->contest_id." ".$res->round_id." starting > /dev/null 2>&1 & ");
        }

        $record = ContestRounds::where('contest_id',$request->contest_id)->orderBy('id','ASC')->get();
        foreach($record as $row){
            if($row->start==0 && $row->id!=$request->id){
                  $return=response()->json(['success' => false, 'message' => "Please start the round cronologically."]);break;
            }elseif($row->result && $row->id==$request->id){
                  $return= response()->json(['success' => false, 'message' => "Restart not allowed."]);break;
            }else{
               \App\Models\Contest::where('id',$request->contest_id)->update(['contest_status'=>1]);
                ContestRounds::where('id',$request->id)->update(['start'=>1]);

                   $return= response()->json(['success' => true, 'message' => "Round started successfully"]);
                   exec("php ".base_path()."/artisan contest:update ".$request->contest_id." ".$res->round_id." start > /dev/null 2>&1 & ");
                   break;
              }
            }


        return $return;
    }

    public function announce_result(Request $request)
    {

        $contestDet = \App\Models\Contest::find($request->contest_ids);
        $contestDet->timer = gmdate('Y-m-d H:i:s');
        $contestDet->save();

        $row = ContestRounds::where('id',$request->ids)->orderBy('id','ASC')->first();

            if($row->start==0){
                  return response()->json(['success' => false, 'message' => "Please start the round first."]);
            }elseif($row->result){
                  return response()->json(['success' => false, 'message' => "Result already announced"]);
            }else{
                ContestRounds::where('id',$request->ids)->update(['result'=>$request->result]);

                  $latest_contest=ContestRounds::where('contest_id',$request->contest_ids)->latest()->first();

                  $res = DB::table('contest_result')->where(['contest_id'=>$request->contest_ids,'round_id'=>$row->round_id,'user_prediction'=>$request->result])->update(['points'=>1]);

                  $res1 = DB::table('contest_result')->where(['contest_id'=>$request->contest_ids,'round_id'=>$row->round_id,'requested_help'=>1])->update(['points'=>1,'user_prediction'=>$request->result]);

                    $total_rounds = ContestRounds::where('contest_id',$request->contest_ids)->count();
                exec("php ".base_path()."/artisan contest:update ".$request->contest_ids." ".$row->round_id." result > /dev/null 2>&1 & ");
                exec("php ".base_path()."/artisan contest:update ".$request->contest_ids." ".$row->round_id ." winners_update > /dev/null 2>&1 & ");
                if($res1 == 1 || $res == 1 ) {



                }

                  if($total_rounds==$row->round_id){
                      //announce result
                    //$ret = $this->announceFinalresult($request->contest_ids);
                    //if($ret == true) {
                        exec("php ".base_path()."/artisan contest:update ".$row->contest_id." ".$row->round_id." result > /dev/null 2>&1 & ");



                    //}

                  }
                  return response()->json(['success' => true, 'message' => "Updated successfully"]);
              }

    }
     public function announceWinner(Request $request)
    {
        $ret = $this->announceFinalresult($request->contest_id);
        $contestDet = \App\Models\Contest::find($request->contest_id);
        $contestDet->contest_status = 2;
        $contestDet->save();
        exec("php ".base_path()."/artisan contest:win ".$request->contest_id."  > /dev/null 2>&1 & ");
        return response()->json(['success' => true, 'message' => "Updated successfully"]);
    }

    private function announceFinalresult($contest_id){


          // $result= DB::select('user_id',DB::raw('SUM(points) as points'))->table('contest_result')->where(['contest_id'=>$contest_id])->groupBy('user_id')->orderBy('points','DESC')->get();
         //  ContestWinner::
         $result = \App\Models\ContestResult::select('contest_result.user_id','users.name','contest_result.contest_id',DB::raw('SUM(contest_result.points) as points'))->where(['contest_result.contest_id'=>$contest_id])->join('users','contest_result.user_id','users.id')->groupBy(['contest_result.user_id','users.id','contest_result.contest_id'])->orderBy('points','DESC')->get();
         $round_id = \App\Models\ContestRounds::where('contest_id',$contest_id)->orderBy('round_id','desc')->limit(1)->first();
         $totalRounds = $round_id->round_id;
         $points=  0;
         if($result->count() > 0 )
         $points= $result[0]->points;
         $winner_position = 1;
         $count=1;
         $contest = \App\Models\Contest::find($contest_id);
         ContestWinner::where('contest_id',$contest_id)->delete();
         foreach($result as $key=> $row){
             if($row->points>0){
                    $winner=new ContestWinner();
                    $winner->user_id=$row->user_id;
                    $winner->contest_id=$contest_id;
                    $winner->points=$row->points;
                    $winner->winner_position= 0;
                    if($row->points == $totalRounds) {
                        $winner->winner_position= 1;
                        $winner->amount=$contest->first_prize;
                    }
                    if($totalRounds > 1 &&  $row->points == ($totalRounds-1) ) {
                        $winner->winner_position=2;
                         $winner->amount=$contest->second_prize;
                    }
                    if($totalRounds > 2 &&  $row->points == ($totalRounds-2) ) {
                        $winner->winner_position=3;
                        $winner->amount=$contest->third_prize;
                    }
                    if($winner->winner_position > 0 ) {
                        $winner->save();
                    }
                 /*$winner=new ContestWinner();
                 $winner->user_id=$row->user_id;
                 $winner->contest_id=$contest_id;
                 $winner->points=$row->points;

                 if($points==$row->points){
                     $winner->winner_position=$winner_position;
                 }else{
                      $count++;
                      $winner->winner_position=$count;

                 }

                 if($winner->winner_position==1){
                      $winner->amount=$contest->first_prize;
                 }elseif($winner->winner_position==2){
                      $winner->amount=$contest->second_prize;
                 }else{
                       $winner->amount=$contest->third_prize;
                 }
                 $winner->save();
                 $points=$row->points;
                 $winner_position=$count;
                 if($count>3){
                     break;
                 }*/
             }

         }
          $winners = \App\Models\ContestWinner::select('winner_position',DB::raw('count(user_id) as count'),'amount')->where("contest_id", $contest_id)
                        ->groupBy(['winner_position','amount'])
                        ->get();
          foreach ($winners as $key => $value) {
            $amount = round($value->amount/$value->count,1);
             // \App\Models\ContestWinner::where('contest_id',$contest_id)->where('winner_position',$value->winner_position)->update(['amount'=>$amount]);
             $uids = \App\Models\ContestWinner::where('contest_id',$contest_id)->where('winner_position',$value->winner_position)->get();
             foreach ($uids as $key1 => $value1) {
                $user = \App\Models\Users::find($value1->user_id);
                $user->wallet = (int) round($user->wallet+$amount);
                $user->total_earning = (int) round($user->total_earning+$amount);
                $user->save();


                $obj = new \App\Models\PaymentReport();
                $obj->transaction_type = 1;
                $obj ->user_id  = $value1->user_id;
                $obj->contest_won_prize = $amount;
                $obj->current_wallet_amount = $user->wallet;
                $obj ->redeem_amount  = 0;                
                $obj ->payment_gateway  = "";
                $obj->payment_gateway_account = "";
                $obj->total_amount = $user->wallet;
                $obj->created_at = gmdate('Y-m-d H:i:s');
                $obj->save();

             }
          }
          return true;



    }

    public function play_ads(Request $request)
    {

        $row = ContestRounds::where('id',$request->play_id)->orderBy('id','ASC')->first();
        $nextRound = ContestRounds::where('round_id',$row->round_id+1)->first();
        $contestDet = \App\Models\Contest::find($row->contest_id);
        $contestDet->timer = gmdate('Y-m-d H:i:s');
        if($nextRound !=null) {
            $contestDet->current_round_id = $nextRound->round_id;
        }
        $contestDet->save();
            if($row->start==0){
                  return response()->json(['success' => false, 'message' => "Please start the round first."]);
            }elseif(!$row->result){
                  return response()->json(['success' => false, 'message' => "Please announce Result"]);
            }elseif($row->play){
                  return response()->json(['success' => false, 'message' => "Ad already played"]);
            }else{
                ContestRounds::where('id',$request->play_id)->update(['play'=>1]);
                exec("php ".base_path()."/artisan contest:update ".$row->contest_id." ".$row->round_id." play_ads > /dev/null 2>&1 & ");
                 exec("php ".base_path()."/artisan contest:update ".$request->contest_ids." ".$row->round_id ." winners_update > /dev/null 2>&1 & ");
                  return response()->json(['success' => true, 'message' => "Updated successfully"]);
              }

    }

    public function contest_user($id=null){

        $page_heading = "Joined Users";
        $contest = \App\Models\Contest::find($id);
        $customers = \App\Models\ContestJoin::where('contest_joined.contest_id',$id)
            ->distinct('contest_joined.user_id')->join('users','users.id','contest_joined.user_id')->with('contest')
            ->leftJoin('country', 'country.country_dial_code', '=', 'users.dial_code')
           ->leftjoin('contest_winners', function($join)
            {
                $join->on('contest_winners.contest_id', '=', 'contest_joined.contest_id');
                $join->on('contest_winners.user_id','=', 'contest_joined.user_id');
            })
            ->get(['users.name','users.id as id' ,'users.dial_code','users.*','country.country_name','users.id','contest_winners.points','contest_winners.winner_position','contest_winners.amount','contest_winners.won_amount','contest_joined.created_at','contest_joined.contest_id','contest_joined.user_id']);
         


        return view('admin.contest.joined_users', compact('customers', 'page_heading','contest'));

    }

    public function joinedResult(Request $request)
    {
      $page_heading = "Contest Result: ";
      $userdetails = \App\Models\Users::find($request->user_id);
      $page_heading = "Contest Result of ".$userdetails->name;
      $contest = \App\Models\Contest::find($request->contest_id);
      $points = \App\Models\ContestResult::where('contest_result.contest_id',$request->contest_id)->where('contest_result.user_id',$request->user_id)->where('points',1)->count();

      $result = \App\Models\ContestResult::where('contest_result.contest_id',$request->contest_id)->where('contest_result.user_id',$request->user_id)
           ->join('users','users.id','contest_result.user_id')
           ->leftjoin('contest_winners', function($join)
            {
                $join->on('contest_winners.contest_id', '=', 'contest_result.contest_id');
                $join->on('contest_winners.user_id','=', 'contest_result.user_id');
            })
           ->orderBy('contest_result.round_id','asc')
            ->get(['users.name','users.id','contest_winners.winner_position','contest_winners.amount','contest_result.created_at','contest_result.contest_id','contest_result.user_id','contest_result.round_id','contest_result.user_prediction','contest_result.points','contest_result.requested_help'])->toArray();
        $total_rounds = \App\Models\ContestRounds::where('contest_id',$request->contest_id)->where('start',1)->orderBy('round_id','desc')->limit(1)->get('round_id')->first(); 
        $roundplays  = array_column($result,'round_id');
        if($total_rounds !=null) {
            $total_rounds = $total_rounds->round_id;
        } else {
            $total_rounds  = 0;
        }        


      return view('admin.contest.user_wise_result', compact('result', 'page_heading','points','contest','total_rounds','roundplays'));


    }

    public function saveCompleted(Request $request)
    {
      
        $contestDet = \App\Models\Contest::find($request->contest_id);
        $contestDet->completed_video = $request->completed_video;
        $contestDet->save();   

        $res=ContestRounds::where('contest_id',$request->contest_id)->latest()->first();
        exec("php ".base_path()."/artisan contest:update ".$request->contest_id." ".$res->round_id." save_url > /dev/null 2>&1 & ");

        return response()->json(['success' => true, 'message' => "Updated successfully"]);
    }

    public function downloadQR($id)
    {
        $directory = public_path(config('global.upload_path') . 'qr');
    
        // Create the directory if it doesn't exist
        if (!file_exists($directory)) {
            mkdir($directory, 0755, true); // recursive = true
        }
        $link = config('global.upload_path').'qr/qrcode_'.$id.'.svg';
        $fileDest = public_path($link);
        $qr = \QrCode::size(400)->generate($id,$fileDest );       
        $contest = Contest::with('company')->find($id);
        return view('admin.contest.view_qr',compact('link','contest'));
    }

    public function duplicate($id)
    {
        
        $contest = Contest::where("id", $id)->first();   
        if($contest !=null) {
           
           
            $newCOntest = new  Contest();

            $newCOntest->name     = $contest->name.'_copy';
            $newCOntest->live_link = $contest->live_link;
            $newCOntest->description = $contest->description;
            $newCOntest->contest_ref = generateContestRef();
            $newCOntest->first_prize = $contest->first_prize;
            $newCOntest->second_prize = $contest->second_prize;
            $newCOntest->third_prize = $contest->third_prize;
            $newCOntest->country_id = $contest->country_id;
            $newCOntest->location = $contest->location;
            $newCOntest->latitude = $contest->latitude;
            $newCOntest->longitude = $contest->longitude;
            $newCOntest->contest_type = (int)$contest->contest_type;
            
            $newCOntest->live_notified = 0;
            
            $newCOntest->instagram_link = $contest->instagram_link;
            $newCOntest->twitter_link = $contest->twitter_link;
            $newCOntest->facebook_link = $contest->facebook_link;
            $newCOntest->youtube_link = $contest->youtube_link;
            $newCOntest->website_link = $contest->website_link;
            $newCOntest->status     = 0;
            $newCOntest->company_id = $contest->company_id;
            $newCOntest->banner_image = $contest->banner_image;
            $newCOntest->save();
            $contest_rounds = ContestRounds::where("contest_id", $id)->orderBy('id','ASC')->get();
            foreach($contest_rounds as $rounds) {
                $rounds = $rounds->toArray();
                $rounds['contest_id'] = $newCOntest->id;
                unset($rounds['start']);
                unset($rounds['result']);
                unset($rounds['play']);
                unset($rounds['id']);
                 $rounds['start'] = 0;
                 $rounds['result'] = '';
                 $rounds['play'] = 0;
                contestRounds::insert($rounds);
            }
        }
        
        return response()->json(['success' => true, 'message' => "Duplicated successfully"]);
    }

}