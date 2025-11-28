<?php

namespace App\Console\Commands;

use Illuminate\Console\Command;
use Kreait\Firebase\Database;
use App\Models\Users;
use App\Models\Notifications;
use Illuminate\Support\Facades\Log;

class AdminNotification extends Command
{
    protected $signature = 'send:admin_notification {--uri2=}';
    protected $description = 'Send admin notification to users';

    protected $database;

    public function __construct(Database $database)
    {
        parent::__construct();
        $this->database = $database;
    }

    public function handle()
    {
        
        $notificationsid = $this->option("uri2");
        

        $notifications = Notifications::find($notificationsid);
        if (!$notifications) {
            
            return Command::FAILURE;
        }

        $title = $notifications->title;
        $description = $notifications->description;
        $image = $notifications->image;
        $ntype = 'public-notification';

        $users = Users::where("user_type",'user')->get();

        

        foreach ($users as $user) {
            $notification_id = time(); 
           
            if(isset($user->fcm_token)){
        
            prepare_notification($this->database,$user, $title, $description, $ntype,$notificationsid ,'service',$image);
            }
        }

        return Command::SUCCESS;
    }
}
