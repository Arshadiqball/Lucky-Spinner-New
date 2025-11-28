<?php

namespace App\Console\Commands;

use Illuminate\Console\Command;
use Kreait\Firebase\Database;
use App\Models\Contest;
use App\Models\Users;
use Carbon\Carbon;

class NewContestToGoLive extends Command
{
    protected $signature = 'newcontest:live';
    protected $description = 'Notify users when a contest is about to go live in 5 minutes';

    protected $database;

    public function __construct(Database $database)
    {
        parent::__construct();
        $this->database = $database;
    }

    public function handle()
    {
        date_default_timezone_set('Asia/Dubai');

       $current_time = now()->addMinutes(7)->format('Y-m-d H:i');

        //Fetch contests that are about to start
        $contests = Contest::where('uae_starttime', $current_time)
            ->where('live_notified', 0)
            ->where('contest_status', 0)
            ->where('status', 1)
            ->get();
        // $targetTime = Carbon::now()->addMinutes(5);
        // $startWindow = $targetTime->copy()->startOfMinute()->format('Y-m-d H:i:s');
        // $endWindow   = $targetTime->copy()->endOfMinute()->format('Y-m-d H:i:s');

        // // Debug info in logs
        // $this->info("Checking contests between $startWindow and $endWindow");

        // $contests = Contest::whereBetween('uae_starttime', [$startWindow, $endWindow])
        //     ->where('live_notified', 0)
        //     ->where('contest_status', 0)
        //     ->where('status', 1)
        //     ->get();

        if ($contests->isEmpty()) {
            $this->info("No contests going live between  $startWindow and $endWindow.");
            return Command::SUCCESS;
        }

        // Fetch all active users
        $users = Users::where("user_type", 'user')
            ->whereNotNull('access_token')
            ->get();

        foreach ($contests as $contest) {
            $title = "Contest will be live in 5 minutes";
            $description = $contest->name . " contest goes live in 5 minutes";
            $contest_id = $contest->id;
            $image = $contest->banner_image;
            $ntype = 'contest-live';

            foreach ($users as $user) {
                if (isset($user->fcm_token)) {
                    prepare_notification(
                        $this->database,
                        $user,
                        $title,
                        $description,
                        $ntype,
                        $contest_id,
                        'contest',
                        $image
                    );
                }
            }

            // Mark this contest as notified
            $contest->live_notified = 1;
            $contest->save();

            $this->info("Notification sent for contest ID: {$contest_id}");
        }

        return Command::SUCCESS;
    }
}
