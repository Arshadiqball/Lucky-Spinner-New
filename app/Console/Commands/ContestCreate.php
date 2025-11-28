<?php

namespace App\Console\Commands;

use Illuminate\Console\Command;
use Illuminate\Support\Facades\Log;
use Illuminate\Support\Facades\Artisan;
use Illuminate\Support\Facades\DB;
use Kreait\Firebase\Database;


class ContestCreate extends Command
{
    /**
     * The name and signature of the console command.
     *
     * @var string
     */
    protected $signature = 'contest:create {contest_id}';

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
       
       	$contestDetails = \App\Models\Contest::where("id", $contest_id)->first();
        
        $fb_user_refrence = $this->database->getReference('contestDetail/'.$contest_id.'/')
        									->update([
										        	'first_price'=>$contestDetails->first_prize,
										        	'second_price'=>$contestDetails->second_prize,
										        	'third_prize'=>$contestDetails->third_prize,
										        	'name'=>$contestDetails->name,
                                                    'image'=>$contestDetails->banner_image,
                                                    'contest_status'=>'0',
										        ]);   

        $title = 'New Contest: ' . $contestDetails->name;
        $description = 'Join now and compete to win exciting prizes!';
        $type = 'contest';
        $image = $contestDetails->banner_image;

        // Get all users
        $users = \App\Models\Users::where('user_type', 'user')->get();

        foreach ($users as $user) {
            if (!empty($user->fcm_token)) {
                // Send notification using your helper function
                prepare_notification(
                    $this->database,
                    $user,
                    $title,
                    $description,
                    $type,
                    $contest_id,
                    'contest',
                    $image
                );
            }
        }
         
        
    }
}
