<?php

namespace App\Http\Controllers\Admin;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Facades\Hash;
use App\Models\AdminUser;
use App\Models\Users;
use App\Models\CustomerBooking;
use App\Models\City;
use App\Models\CustomerRequests;


class CustomerController extends Controller
{
    public function index(Request $request){
        $customers = Users::where("user_type",'user')->where('is_deleted',NULL)->orderBy('id','DESC')->get();
        //dd($customers);

        return view('admin.customers.index', compact('customers'));
    }

    public function customer_requests()
    {
        $page_heading = "Customer In Queries";
        $customer_requests  = CustomerRequests::with('user','property','service')->orderBy('id', 'Desc')->get();
        return view('admin.customers.customer_requests',compact('page_heading','customer_requests'));
    }
    
    public function edit(Request $request, $id){
        $page_title = "Edit Customer";
        $customers = Users::where("id", $id)->first();
        $country  = DB::table('country')->where(['country_status' => 1])->get();
        $city = DB::table('city')->select('id', 'city_name_en')->where(["status" => 1, "country_id" => $customers->country_id])->get();
        $gender  =  config('global.gender');
        return view('admin.customers.form', compact('page_title','customers','country','city','gender'));
    }
    public function viewCustomer(Request $request, $id){
        $page_title = "View Customer";
        $customers = Users::where("id", $id)->with('country')->first();
        $country  = DB::table('country')->where(['country_status' => 1,'country_dial_code' =>$customers->dial_code])->first();

        $city = DB::table('city')->select('id', 'city_name_en')->where(["status" => 1, "country_id" => $customers->country_id])->get();
        $total_competitions_joined = \App\Models\ContestResult::where('user_id',$id)->distinct('contest_id')->count(); 
        $referalcodeused = null;
        if($customers->invitation_code !=null) {
            $referalcodeused = Users::where('reg_source',$customers->invitation_code)->get();
        } 
        $gender  =  config('global.gender');
        return view('admin.customers.view', compact('page_title','customers','country','city','gender','total_competitions_joined','referalcodeused'));
    }
    public function save(Request $request){
        
        if($request->id != null){
            $customers = Users::find($request->id);
        }else{
           return redirect()->route('admin.brands')->with('error', 'Error occured');
        }
      
        $customers->name = $request->first_name.' '.$request->last_name;
        $customers->first_name = $request->first_name;
        $customers->last_name = $request->last_name;
        $customers->user_email = $request->email;
        $customers->phone_number = $request->phone_number;
        $customers->dial_code = $request->dial_code;
        $customers->country_id = $request->country_id;
        $customers->city_id = $request->city_id;
        $customers->gender = $request->gender;
        $customers->birthday = date('Y-m-d',strtotime($request->birthday));
        if($request->file("image")){
            $response = image_upload($request,'user','image');
            if($response['status']){
                $customers->image = $response['link'];
            }
        }
         $customers->save();
        return redirect()->route('admin.customers')->with('message', 'Record has been saved successfully');
    }

    public function delete(Request $request){
        $record = Users::find($request->id);
        if($record){
            $record->status=0;
            $record->is_deleted=1;
            $record->email = $record->id.'_deleted_'.$record->email;
            $record->user_email = $record->id.'_deleted_'.$record->user_email;
            $record->phone_number = $record->id.'_deleted_'.$record->phone_number;
            $record->save();
            return response()->json(['success' => true, 'message' => "Record has been delete successfully"]);
        } 
        return response()->json(['success' => false, 'message' => "Something went wrong."]);
    }
    
    public function getPurchaseCount($user_id,$type){
        return CustomerBooking::where(['user_id'=>$user_id,'type'=>$type])->count();
    }     
    public function city_name($id){
        return City::where(['id'=>$id])->value('city_name_en')??'';
    }     

    public function referral_list($name){
     
     $customers = Users::where('status',1)->where("user_type",'user','country')->orWhereNull("user_type")->orderBy('id','DESC')
     ->inRandomOrder()
    ->limit(5)
     ->get();
        //dd($customers);
        return view('admin.customers.random', compact('customers', 'name'));
        
    }

    public function contests(Request $request)
    {
        $user_id = $request->id;
        $contests = \App\Models\ContestJoin::select(['contests.id','contests.contest_ref','contests.name','contests.banner_image','contest_winners.points','contest_winners.winner_position','contest_winners.amount','contests.start_date','contests.start_time','contests.completed_video','contest_joined.user_id', 'company.company_name as company_name',DB::raw('(select coalesce(count(requested_help),0)  from contest_result where contest_id = contests.id and user_id='.$user_id.' and requested_help=1) as wrong_enabled')])->where('contest_joined.user_id',$user_id)->leftjoin('contest_winners', function($join) use($user_id)
                                     {
                                       $join->on('contest_winners.contest_id', '=', 'contest_joined.contest_id');
                                       $join->where('contest_winners.user_id', '=', $user_id);

                                     })->join('contests','contests.id','contest_joined.contest_id')
                                     ->leftJoin('company', 'company.id', '=', 'contests.company_id')
                                      ->orderBy('contests.id','desc')->get();
                                      
                                      
        return view('admin.customers.contests', compact('contests'));
        
    }

    public function payments(Request $request)
    {   
        $page_heading = "Payment History";
        $payments = \App\Models\PaymentReport::with('user')->orderBy('id','desc')->where('user_id',$request->id)->get();
        return view('admin.customers.payment_history',compact('page_heading','payments'));
    }


}
