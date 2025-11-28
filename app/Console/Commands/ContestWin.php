<?php

namespace App\Console\Commands;

use Illuminate\Console\Command;
use Illuminate\Support\Facades\Log;
use Illuminate\Support\Facades\Artisan;
use Illuminate\Support\Facades\DB;
use Kreait\Firebase\Database;

class ContestWin extends Command
{
    /**
     * The name and signature of the console command.
     *
     * @var string
     */
    protected $signature = 'contest:win {contest_id}';

    /**
     * The console command description.
     *
     * @var string
     */
    protected $description = 'Command description';

    /**
     * Create a new command instance.
     *
     * @return void
     */
    public function __construct(Database $database)
    {
        parent::__construct();
        $this->database = $database;

    }

    /**
     * Execute the console command.
     *
     * @return mixed
     */
    public function handle()
    {
        date_default_timezone_set('Asia/Dubai');
        $contest_id = $this->argument('contest_id');
        $contestDetails = \App\Models\Contest::find($contest_id);
        $result  = \App\Models\ContestWinner::with(['user'=>function($q){
            $q->select('id','name','device_token','firebase_user_key','email');
        },'contest'])->where('contest_id',$contest_id)->orderBy('winner_position','asc')->get();
        $winners = [];
        $fb_user_refrence = $this->database->getReference('contestDetail/'.$contest_id.'/')
                                            ->update([
                                                    'contest_status'=>'2',

                                                ]);

        $winners = \App\Models\ContestWinner::select('winner_position',DB::raw('count(user_id) as count'),'amount')->where("contest_id", $contest_id)
                        ->groupBy(['winner_position','amount'])
                        ->get();
        $first_prize = 0;
        $second_prize = 0;
        $thir_prize = 0;
        foreach ($winners as $key => $value) {
            $amount = round($value->amount/$value->count,1);
            if($value->winner_position  ==1 ) {
              $first_prize = $value->count;
            } else if($value->winner_position  == 2 ) {
              $second_prize = $value->count;
            } else if($value->winner_position  == 3 ) {
              $thir_prize = $value->count;
            }
            $uids = \App\Models\ContestWinner::where('contest_id',$contest_id)->where('winner_position',$value->winner_position)->get(); print_r($uids );
             foreach ($uids as $key1 => $value1) {
                $nAr = ['earned_points'=>(string)$value1->points,
                        'won_amount' =>(string)$amount,
                        'won_position'=> (string)$value1->winner_position
                    ];
                    $this->database->getReference('contestDetail/'.$contest_id.'/participant_users/'.$value1->user_id.'/')->update(
                                                    $nAr

                                                    );
                    \App\Models\ContestWinner::where('contest_id',$contest_id)->where('winner_position',$value->winner_position)->update(['won_amount'=>$amount]);
             }
        }
        \App\Models\Contest::where('id',$contest_id)->update([
                                                        'first_prize_winner_count'=>$first_prize,
                                                        'second_prize_winner_count'=>$second_prize,
                                                        'third_prize_winner_count'=>$thir_prize,
                                                      ]);
        $winnerusers = [];
        foreach ($result as $key => $value) {
            $ntype          = 'contest-result';
            $notification_id = time();
            $Users  = $value->user;
            $winnerusers[] =  $value->user_id;
            $title = "You won the contest";
            $name = $Users->name;
            $email = $Users->email;
            $winnerCount = \App\Models\ContestWinner::where('contest_id', $contest_id)
                ->where('winner_position', $value->winner_position)
                ->count();

            // Calculate per-winner amount (different for 1st, 2nd, 3rd)
            $perWinnerAmount = ($winnerCount > 0) ? $value->amount / $winnerCount : 0;
            $wonAmount = '$' . number_format($perWinnerAmount, 2);
            // if($value->winner_position == 1) {
            //     $description = "You got first prize in ".$value->contest->name.' contest ';
            // } else if($value->winner_position == 2) {
            //     $description = "You got second prize in ".$value->contest->name.' contest';

            // } else if($value->winner_position == 3) {
            //     $description = "You got third prize in ".$value->contest->name.' contest';
            // }
            if ($value->winner_position == 1) {
                $description = "You got first prize in " . $value->contest->name . " contest and won {$wonAmount}.";
            } else if ($value->winner_position == 2) {
                $description = "You got second prize in " . $value->contest->name . " contest and won {$wonAmount}.";
            } else if ($value->winner_position == 3) {
                $description = "You got third prize in " . $value->contest->name . " contest and won {$wonAmount}.";
            }
            if(in_array($value->winner_position, [1,2,3])) {
                $msg = view('email_templates.contest_email', compact('name','title','description'));
                send_email($email,$title,$msg);
            }
            $fb_user_refrence = $this->database->getReference('contestDetail/'.$contest_id.'/participant_users/'.$value->user_id)->update(['won_position'=>$value->winner_position]);
            if(!empty($Users->firebase_user_key))
            {
                  $notification_data["Notifications/" . $Users->firebase_user_key . "/" . $notification_id] = [
                      "title" => $title,
                      "description" => $description,
                      "notificationType" => $ntype,
                      "createdAt" => date("d-m-Y H:i:s", $notification_id),
                      "contest_id" => (string) $contest_id,
                      "url" => "",
                      "imageURL" => $contestDetails->banner_image,
                      "read" => "0",
                      "seen" => "0",
                  ];

                  $this->database->getReference()->update($notification_data);
            }

            if (!empty($Users->device_token))
            {
                  $res = send_single_notification(
                      $Users->device_token,
                      [
                          "title" => $title,
                          "body" => $description,
                          "icon" => 'myicon',
                          "sound" => 'default',
                          //"click_action" => "EcomNotification",
                      ],
                      [
                          "type" => $ntype,
                          "notificationID" => $notification_id,
                          "contest_id" => (string) $contest_id,
                          "imageURL" => $contestDetails->banner_image]
                  );
            }

        }
        print_R($winnerusers );
        $otherJoiners =  \App\Models\ContestJoin::where('contest_id',$contest_id)->with(['user'=>function($q){
            $q->select('id','name','device_token','firebase_user_key','email','fcm_token');
        }]);
        if(!empty($winnerusers)) {
            $otherJoiners =   $otherJoiners ->whereNotIn('user_id',$winnerusers);
        }
        $otherJoiners =   $otherJoiners ->get();
        foreach ($otherJoiners as $key => $value) {
            $Users  = $value->user;
            $ntype          = 'contest-result';
            $notification_id = time();

            $title = "Contest Completed";
            $description = "Better luck next time";
            $name = $Users->name;
            $msg = view('email_templates.contest_email', compact('name','title','description'));
            send_email($Users->email,$title,$msg);

            if(!empty($Users->firebase_user_key))
            {
                  $notification_data["Notifications/" . $Users->firebase_user_key . "/" . $notification_id] = [
                      "title" => $title,
                      "description" => $description,
                      "notificationType" => $ntype,
                      "createdAt" => date("d-m-Y H:i:s", $notification_id),
                      "contest_id" => (string) $contest_id,
                      "url" => "",
                      "imageURL" =>  (string) $contestDetails->banner_image,
                      "read" => "0",
                      "seen" => "0",
                  ];

                  $this->database->getReference()->update($notification_data);
            }
            print_r(  $Users);
            if (!empty($Users->fcm_token))
            {
                  $res = send_single_notification(
                      $Users->fcm_token,
                      [
                          "title" => $title,
                          "body" => $description,
                          "icon" => 'myicon',
                          "sound" => 'default',
                          //"click_action" => "EcomNotification",
                      ],
                      [
                          "type" => $ntype,
                          "notificationID" => $notification_id,
                          "contest_id" => (string) $contest_id,
                          "imageURL" => (string)$contestDetails->banner_image]
                  );
                  print_R($res);
            }
        }
    }
}
