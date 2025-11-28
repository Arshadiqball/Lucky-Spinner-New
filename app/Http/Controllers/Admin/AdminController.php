<?php

namespace App\Http\Controllers\Admin;

use App\Http\Controllers\Controller;
use App\Models\Amenity;
use App\Models\Article;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;
use App\Models\Property;
use App\Models\VehicleCategory;
use App\Models\VehicleType;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Facades\Hash;
use App\Models\AdminUser;
use App\Models\Subscription;
use App\Models\RatingReview;
use App\Models\Users;
use App\Models\Contest;
use App\Models\ContestWinner;
use App\Models\CustomerBooking;
use App\Models\CustomerRequests;
use App\Models\VendorStore;
use App\Models\Yacht;
use App\Models\Car;
use App\Models\Watch;

use Carbon\Carbon;

class AdminController extends Controller
{
    public function dashboard(Request $request){
        
       
        $customer_count         = Users::where("user_type",'user')->orWhereNull("user_type")->count();
        $total_contest_count    =  Contest::where('status','!=',2)->count();
        $winner                 =  ContestWinner::count();

        $upcoming_contest_count =  Contest::where('contest_time','>=',date('Y-m-d H:i:s'))->where('status','!=',2)->count();

        for($i=1;$i<=12;$i++) {
            $month = ($i<=9) ? '0'.$i :$i;
            $date = date('Y-'.$month.'-01');
            $end =  date('Y-m-t',strtotime($date));
            $customers[$i] = Users::where("user_type",'user')->whereDate('created_at','>=',$date)->whereDate('created_at','<=',$end)->count();
            $winners[$i]                 =  ContestWinner::whereDate('created_at','>=',$date)->whereDate('created_at','<=',$end)->count();
        }
        return view('admin.dashboard', compact('total_contest_count','upcoming_contest_count','customer_count','winner','customers','winners'));
    }


    public function subscibed_users(Request $request){
        $subscribed_users = Subscription::orderBy('id', 'desc')->get();
        return view('admin.subscribe_email_list', compact('subscribed_users'));
    }

    public function rating_reviews(Request $request){
        $rating_reviews = RatingReview::with('property','users')->orderBy('id', 'desc')->get();

        return view('admin.rating_reviews', compact('rating_reviews'));
    }


    public function changePassword(Request $request){

        return view('admin.change_password');
    }

    public function changePasswordSave(Request $request){

        $current_password = Auth::User()->password;
        if(Hash::check($request->old_password, $current_password)){
            $user = Users::find(Auth::User()->id);
            $user->password = Hash::make($request->new_password);
            $user->save(); 
            return response()->json(['success' => true, 'message' => "Password has been changed successfully"]);
        }
        else
        {           
            return response()->json(['success' => false, 'message' => "Incorrect current password"]);  
        }
    }

    public function logout(Request $request){
        Auth::logout();
        return redirect()->route('admin.login');
    }
    
    private function getGraphData($type){
      //  return 0;
         $users=CustomerBooking::select('id','created_at')->where('type',$type)->get()->groupBy(function ($date) {
            return Carbon::parse($date->created_at)->format('m');
        });
        $usermcount = [];
        $userArr = [];

            foreach ($users as $key => $value) {
                   $usermcount[(int)$key] = count($value);
                }

                for($i = 1; $i <= 12; $i++){
                       if(!empty($usermcount[$i])){
                              $userArr[$i] = $usermcount[$i];    
                         }else{
                              $userArr[$i] = 0;    
                        }
                }
                
                return $userArr;
     }

}
