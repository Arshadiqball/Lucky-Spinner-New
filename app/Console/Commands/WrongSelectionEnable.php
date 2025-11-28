<?php

namespace App\Console\Commands;

use Illuminate\Console\Command;
use Illuminate\Support\Facades\Log;
use Illuminate\Support\Facades\Artisan;
use Illuminate\Support\Facades\DB;
use Kreait\Firebase\Database;

class WrongSelectionEnable extends Command
{
    /**
     * The name and signature of the console command.
     *
     * @var string
     */
    protected $signature = 'enable:wrongselection {user_id}';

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
        $user_id = $this->argument('user_id');
        $Users = \App\Models\Users::find($user_id);  print_r($Users);
        $ntype          = 'enable_wrong';
        $title =    "Correct Wrong selection";
        $description =    "Correct Wrong selection enabled in your account";
        $notification_id = time();
        if(!empty($Users->firebase_user_key))
        {
            $notification_data["Notifications/" . $Users->firebase_user_key . "/" . $notification_id] = [
                  "title" => $title,
                  "description" => $description,
                  "notificationType" => $ntype,
                  "createdAt" => date("d-m-Y H:i:s", $notification_id),
                  "user_id" => (string) $user_id,
                  "url" => "",
                  "imageURL" => asset('image.jpeg'),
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
                  "user_id" => (string) $user_id,
                  "imageURL" => asset('image.jpeg')]
            );
        }

    }
}
