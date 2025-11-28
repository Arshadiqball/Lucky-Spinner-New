<?php

namespace App\Console\Commands;

use Illuminate\Console\Command;
use Illuminate\Support\Facades\Log;
use Illuminate\Support\Facades\Artisan;
use Illuminate\Support\Facades\DB;
use Kreait\Firebase\Database;

class NewContestCreated extends Command
{
    /**
     * The name and signature of the console command.
     *
     * @var string
     */
    protected $signature = 'contest:new {contest_id}';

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
        print_r($contestDetails);
        $push_dat = [];
        $notification_data = [];
        $ntype          = 'contest-new';

       	if($contestDetails !=null) {
          $title = "New Contest";
          $description = $contestDetails->name;
            $users = \App\Models\Users::where("user_type",'user')->where('status',1)->get();
            foreach ($users as $key => $Users) {

              $name = $Users->name;
              $msg = view('email_templates.contest_email', compact('name','title','description'));
              send_email($Users->email,$title,$msg);

                $notification_id = time();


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

                  //$this->database->getReference()->update($notification_data);
                } //print_r($notification_data);

                if (!empty($Users->fcm_token))
                {
                  $push_dat[] = $Users->fcm_token;

                  /*$res = send_single_notification(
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
                          "imageURL" => get_uploaded_image_url($contestDetails->banner_image,'contest_image_upload_dir','contest.png')]
                  );*/
                }
            }

            if(!empty($push_dat))
              {

                  $res = send_multicast_notification($push_dat,
                  [
                      "title" => $title,
                      "body" => $description,
                      "icon" => 'myicon',
                      "sound" => 'default',
                      "click_action" => "EcomNotification",
                  ],
                  [
                      "type" => $ntype,
                      "notificationID" => $notification_id,
                      "imageURL" => (string)$contestDetails->banner_image,
                      "contest_id" => (string) $contest_id
                  ]);

                  //echo "<pre>sss";
                 // print_r($push_dat); print_r($res);
              } print_r($notification_data);
              if(!empty($notification_data))
              {
                  $this->database->getReference()->update($notification_data); // print_r($bd_data);
              }

        }
    }
}
