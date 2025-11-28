<?php

namespace App\Console\Commands;

use Illuminate\Console\Command;
use Illuminate\Support\Facades\Log;
use Illuminate\Support\Facades\Artisan;
use Illuminate\Support\Facades\DB;
use Kreait\Firebase\Database;


class ContestUpdate extends Command
{
    /**
     * The name and signature of the console command.
     *
     * @var string
     */
    protected $signature = 'contest:update {contest_id} {round_id} {action}';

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
        $round_id   = $this->argument('round_id');
        $action   = $this->argument('action');
        if($action == 'starting') {
            $contestDet = \App\Models\Contest::find($contest_id);
            $this->database->getReference('contestDetail/'.$contest_id.'/leader_board')
                                                ->update([
                                                        'first_price'=>(string)$contestDet->first_prize,
                                                        'second_price'=>(string)$contestDet->second_prize,
                                                        'third_price'=>(string)$contestDet->third_prize,
                                                        'first_winner_count'=>"0",
                                                        'first_winner_point'=>"0",
                                                        'second_winner_count'=>"0",
                                                        'second_winner_point'=>"0",
                                                        'third_winner_count'=>"0",
                                                        'third_winner_point'=>"0",
                                                        'first_prize_each'=>"0",
                                                        'second_prize_each'=>"0",
                                                        'third_prize_each'=>"0",
                                                        'updated_at'=>gmdate("Y-m-d H:i:s")


                                                    ]); 
        }
        if($action == 'start') {
             $result  =  \App\Models\ContestRounds::where('contest_id',$contest_id)
            ->where('round_id',$round_id)->first();  
            $fb_user_refrence = $this->database->getReference('contestDetail/'.$contest_id.'/')
                                            ->update([
                                                    'contest_status'=>'1',
                                                    
                                                ]); 
            $ad_type =  '';
            if($result->ads !="") {
                 if (strpos($result->ads, 'youtube') > 0 || strpos($result->ads, 'youtu') > 0) {
                    $ad_type =  'youtube';
                } elseif (strpos($result->ads, 'vimeo') > 0) {
                    $ad_type = 'vimeo';
                } 
            }
            $fb_user_refrence = $this->database->getReference('contestDetail/'.$contest_id.'/rounds/'.$round_id.'/')->update([
                'start' => '1',
                'play_ads' => 0,
                'file_type' => $result->file_type,
                'ads' => $result->ads,
                'file_name' => $result->file_name ? get_uploaded_image_url($result->file_name,'contest_image_upload_dir','placeholder.png') : '',
                'ad_type' => $ad_type,
                'timestamp' => ['.sv' => 'timestamp'] // Firebase server timestamp
            ]); 

            //$fb_user_refrence = $this->database->getReference('contestDetail/'.$contest_id.'/rounds/'.$round_id.'/')->update(['start'=>'1','play_ads'=>0,'file_type'=>$result->file_type,'ads'=>$result->ads,'file_name'=>$result->file_name ? get_uploaded_image_url($result->file_name,'contest_image_upload_dir','placeholder.png') :'','ad_type'=>$ad_type]); 

        } else if($action=='save_url') {
            $result  =  \App\Models\ContestRounds::where('contest_id',$contest_id)->where('round_id',$round_id)->first();  
            $fb_user_refrence = $this->database->getReference('contestDetail/'.$contest_id.'/')
                            ->update(['contest_status'=>'3']); 

        } else if($action=='result') {
            $result  =  \App\Models\ContestRounds::where('contest_id',$contest_id)
            ->where('round_id',$round_id)->first();            
            $fb_user_refrence = $this->database->getReference('contestDetail/'.$contest_id.'/rounds/'.$round_id.'/')->update(['start'=>'1','result'=>$result->result,'play_ads'=>0]);  
            /*$contestDet = \App\Models\Contest::find($contest_id);
            
            $this->database->getReference('contestDetail/'.$contest_id.'/leader_board')
                                                ->update([
                                                        'first_price'=>(string)$contestDet->first_prize,
                                                        'second_price'=>(string)$contestDet->second_prize,
                                                        'third_price'=>(string)$contestDet->third_prize,
                                                        'first_winner_count'=>"0",
                                                        'first_winner_point'=>"0",
                                                        'second_winner_count'=>"0",
                                                        'second_winner_point'=>"0",
                                                        'third_winner_count'=>"0",
                                                        'third_winner_point'=>"0",
                                                        'first_prize_each'=>"0",
                                                        'second_prize_each'=>"0",
                                                        'third_prize_each'=>"0",


                                                    ]);  */

        } else if($action == 'play_ads') {
            $result  =  \App\Models\ContestRounds::where('contest_id',$contest_id)
            ->where('round_id',$round_id)->first();  
            $ad_type =  '';
            if($result->ads !="") {
                 if (strpos($result->ads, 'youtube') > 0) {
                    $ad_type =  'youtube';
                } elseif (strpos($result->ads, 'vimeo') > 0) {
                    $ad_type = 'vimeo';
                } 
            }          
            $fb_user_refrence = $this->database->getReference('contestDetail/'.$contest_id.'/rounds/'.$round_id.'/')->update(['start'=>'1','result'=>$result->result,'play_ads'=>1,'file_type'=>$result->file_type,'ads'=>$result->ads,'file_name'=>$result->file_name ? get_uploaded_image_url($result->file_name,'contest_image_upload_dir','placeholder.png') :'','ad_type'=>$ad_type]);    
        } 
        else if($action == 'winners_update') {
             

           /* $fb_user_refrence = $this->database->getReference('contestDetail/'.$contest_id.'/leader_board')
                                            ->update([
                                                    'first_price_participants'=>10,
                                                    'second_price_participants'=>10,
                                                    'third_price_participants'=>10,
                                                ]); */



           

            $user_aggregation = \App\Models\ContestResult::select('user_id','contest_id',DB::raw('sum(points) as total_points'))->where('contest_id',$contest_id)->where('round_id','<=',$round_id) ->groupBy(['user_id','contest_result.contest_id'])->where('points',1)->orderBy('total_points','desc');


            $users = \App\Models\Contest::select('contests.first_prize','contests.second_prize','contests.third_prize','user_agg.total_points',DB::raw('count(user_agg.user_id) as winner_users'))->from(\DB::raw(' ( ' . $user_aggregation->toSql() . ' ) AS user_agg '))
                    ->mergeBindings($user_aggregation->getQuery())
                    ->join("contests", "user_agg.contest_id", "=", "contests.id")
                    ->where("contests.id",$contest_id)
                    ->groupBy(['contests.id','user_agg.total_points'])->orderBy('user_agg.total_points','desc');

            $users = $users ->get()->toArray();  print_r($users);
            if(!empty($users)) { 
                $prizes = $users;  
                $prizes = array_shift($prizes);
                $first_winner_count = $second_winner_count = $third_winner_count = 0;
                $first_winner_point = $second_winner_point = $third_winner_point = 0;
                $first_prize_each = $second_prize_each = $third_prize_each = 0;
                foreach ($users as $key => $value) {
                    if($value['total_points'] == $round_id) {
                        $first_winner_count = $value['winner_users'];
                        $first_winner_point = $value['total_points'];
                        $first_prize_each = round($prizes['first_prize']/$value['winner_users']);
                    }
                    if($round_id > 1 &&  $value['total_points'] == ($round_id-1) ) {
                        $second_winner_count = $value['winner_users'];
                        $second_winner_point = $value['total_points'];
                        if($value['winner_users'] > 0 )
                        $second_prize_each = round($prizes['second_prize']/$value['winner_users']);
                    }
                    if($round_id > 2 &&  $value['total_points'] == ($round_id-2) ) {
                        $third_winner_count = $value['winner_users'];
                        $third_winner_point = $value['total_points'];
                        if($value['winner_users'] > 0 )
                        $third_prize_each = round($prizes['third_prize']/$value['winner_users']);
                    }

                    /*if($key == 0 ) {
                        $first_winner_count = $value['winner_users'];
                        $first_winner_point = $value['total_points'];
                        $first_prize_each = round($prizes['first_prize']/$value['winner_users']);
                    }
                    if($key == 1 ) {
                        $second_winner_count = $value['winner_users'];
                        $second_winner_point = $value['total_points'];
                        if($value['winner_users'] > 0 )
                        $second_prize_each = round($prizes['second_prize']/$value['winner_users']);
                    }
                    if($key == 2 ) {
                        $third_winner_count = $value['winner_users'];
                        $third_winner_point = $value['total_points'];
                        if($value['winner_users'] > 0 )
                        $third_prize_each = round($prizes['third_prize']/$value['winner_users']);
                    }*/
                } 
                
                print_r([
                                                        'first_price'=>(string)$prizes['first_prize'],
                                                        'second_price'=>(string)$prizes['second_prize'],
                                                        'third_price'=>(string)$prizes['third_prize'],
                                                        'first_winner_count'=>(string)$first_winner_count,
                                                        'first_winner_point'=>(string)$first_winner_point,
                                                        'second_winner_count'=>(string)$second_winner_count,
                                                        'second_winner_point'=>(string)$second_winner_point,
                                                        'third_winner_count'=>(string)$third_winner_count,
                                                        'third_winner_point'=>(string)$third_winner_point,
                                                        'first_prize_each'=>(string)$first_prize_each,
                                                        'second_prize_each'=>(string)$second_prize_each,
                                                        'third_prize_each'=>(string)$third_prize_each,


                                                    ]);

                $this->database->getReference('contestDetail/'.$contest_id.'/leader_board')
                                                ->update([
                                                        'first_price'=>(string)$prizes['first_prize'],
                                                        'second_price'=>(string)$prizes['second_prize'],
                                                        'third_price'=>(string)$prizes['third_prize'],
                                                        'first_winner_count'=>(string)$first_winner_count,
                                                        'first_winner_point'=>(string)$first_winner_point,
                                                        'second_winner_count'=>(string)$second_winner_count,
                                                        'second_winner_point'=>(string)$second_winner_point,
                                                        'third_winner_count'=>(string)$third_winner_count,
                                                        'third_winner_point'=>(string)$third_winner_point,
                                                        'first_prize_each'=>(string)$first_prize_each,
                                                        'second_prize_each'=>(string)$second_prize_each,
                                                        'third_prize_each'=>(string)$third_prize_each,
                                                        'updated_at'=>gmdate("Y-m-d H:i:s")


                                                    ]); 
                                                
            }
            
            


             $res = \App\Models\ContestResult::select('user_id',DB::raw('sum(points) as total_points'))->where('contest_id',$contest_id) ->groupBy(['user_id'])->where('points',1)->orderBy('total_points','desc')->get()->toArray();  


            $nAr = [];
            if(!empty($res)) { 
                foreach ($res as $key => $value) {
                    $nAr[$value['user_id']] = ['earned_points'=> $value['total_points']];
                }
                
                $fb_user_refrence = $this->database->getReference('contestDetail/'.$contest_id.'/participant_users/')->update(
                                                    $nAr
                                                        
                                                    );
            }

                                                
            

            
        }
        
    }
}
