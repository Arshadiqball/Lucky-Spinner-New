<?php

namespace App\Http\Controllers\Admin;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;
use App\Models\Country;
use App\Models\Users;
use App\Models\Notifications;
use Validator;
use Kreait\Firebase\Database;
class NotificationController extends Controller
{

 public function __construct(Database $database)
    {
        $this->database = $database;
    }
 public function notifications(Request $request)
    {
        $page_heading = 'Notifications List';
        $notification_list = Notifications::orderBy('id','desc')->get();
        return view('admin.notifications.index', compact('page_heading','notification_list'));
    }


    public function create(Request $request){
        $page_title = "Add New Notifications";
        return view('admin.notifications.form', compact('page_title'));
    }
    
      public function save(Request $request){

          $validator = Validator::make($request->all(),[
            'title'         => 'required',
            'description'   => 'required'
        ]);
        
        if ($validator->fails())
        {
            $status = "0";
            $message = "Validation error occured";
            $errors = $validator->messages();
        }
        else
        {
            $notifications = new Notifications();
                       
            $notifications->title       = $request->title;
            $notifications->description = $request->description;
            $notifications->created_datetime = gmdate('Y-m-d H:i:00');
            $file_name = "";
            if($file = $request->file("image"))
            {
                $file_name = time().str_replace(" ", "", $file->getClientOriginalName());
                $dir = public_path() . '/uploads/notifications/';
                $res =  $file->move($dir,$file_name);
            }
            
            $notifications->image = $file_name;
            if($notifications->save())
            {
                $providersList = [];
                $image = $notifications->image;
                $file_name = $image;
                $usertype = "user";
          

             // exec("php ".base_path()."/artisan send:admin_notification --uri=" . $usertype." --uri2=" . $notifications->id . " --uri3=" . $image . " > /dev/null 2>&1 & ");
                  exec("php " . base_path() . "/artisan send:admin_notification --uri2=" . escapeshellarg($notifications->id) . " > /dev/null 2>&1 &");

                $status ="1";
                $message = "Notification sent successfully";
            }
        }

        return redirect()->route('admin.notifications')->with('message', $message);
    }
    
    public function delete(Request $request)
    {
        $record = Notifications::find($request->id);
        if ($record) {
            $record->delete();
            return response()->json(['success' => true, 'message' => "Record has been delete successfully"]);
        }
        return response()->json(['success' => false, 'message' => "Something went wrong."]);
    }
    
    
    
  
    
}