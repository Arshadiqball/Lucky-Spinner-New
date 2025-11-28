<?php

namespace App\Console\Commands;

use Illuminate\Console\Command;
use Illuminate\Support\Facades\Log;
use Illuminate\Support\Facades\Artisan;
use Illuminate\Support\Facades\DB;
use Kreait\Firebase\Database;

class ContestStarted extends Command
{
    /**
     * The name and signature of the console command.
     *
     * @var string
     */
    protected $signature = 'contest:started {contest_id}';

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
        $contestData = \App\Models\Contest::find($contest_id);
        $contestDetails = \App\Models\ContestJoin::where('contest_id',$contest_id)->with(['user','contest'])->get();
     

       	if($contestDetails !=null) {


            foreach ($contestDetails as $key => $value) {

                $ntype          = 'contest-start';
                $notification_id = time();
                $Users  = $value->user;
                $title = "Contest is live";
                $description = $value->contest->name." is live now";
                if(!empty($Users->firebase_user_key))
                {
                  $notification_data["Notifications/" . $Users->firebase_user_key . "/" . $notification_id] = [
                      "title" => $title,
                      "description" => $description,
                      "notificationType" => $ntype,
                      "createdAt" => date("d-m-Y H:i:s", $notification_id),
                      "contest_id" => (string) $contest_id,
                      "url" => "",
                      "imageURL" => $contestData->banner_image,
                      "read" => "0",
                      "seen" => "0",
                  ];

                  $this->database->getReference()->update($notification_data);
                }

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
                          "order_id" => (string) $contest_id,
                          "imageURL" => $contestData->banner_image]
                  );
                }
            }

        }
    }
}
