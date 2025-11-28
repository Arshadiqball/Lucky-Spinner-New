<?php

namespace App\Http\Controllers\Admin;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Facades\Hash;
use App\Models\AdminUser;
use App\Models\Users;
use App\Models\Property;
use App\Models\Car;
use App\Models\Watch;
use App\Models\Yacht;
use App\Models\CustomerBooking;


class CustomerBookingController extends Controller
{
   
    public function index(Request $request)
    {
        $category=$booking_code='';
        $page_heading = "Purchase List";
        if($request->category!='' || $request->booking_code){
            $category=$request->category;
            $booking_code=$request->booking_code;
              $customer_bookings  = CustomerBooking::with('user','property','car','watch','yacht')->where('booking_code','ilike','%'.$request->booking_code.'%')->where(['type'=>$request->category]);  
            if(isset($request->user)){
                $customer_bookings  = $customer_bookings->where('user_id', $request->user);
            }
                 $customer_bookings  = $customer_bookings->orderBy('id', 'Desc')->get();  
            }else{
        $customer_bookings  = CustomerBooking::with('user','property','car','watch','yacht')->orderBy('id', 'Desc')->get();
        }
        return view('admin.bookings.index',compact('page_heading','customer_bookings','category','booking_code'));
    }
    public function view(Request $request,$id)
    {
        $page_heading = "Purchase View";
        $booking  = CustomerBooking::with('user','property','car','watch','yacht')->find($id);
        if($booking){
            return view('admin.bookings.view',compact('page_heading','booking'));
        }
        return redirect()->route('customer_bookings')->with('error','No booking found');
    }

    public function update_booking_status(Request $request){
        $record = CustomerBooking::find($request->id);
        if($record){
            if($record->status == 'open'){
                $record->status = 'confermed';
                $record->save();
                return response()->json(['success' => true, 'message' => "Booking status has been changed to confirmed successfully"]);
            }

            if($record->status == 'confermed'){
                $record->status = 'completed';
                $record->save();
                return response()->json(['success' => true, 'message' => "Booking status has been changed to Completed successfully"]);
            }

        } 
        return response()->json(['success' => false, 'message' => "Something went wrong."]);
    }
    
     public function my_booking_view(Request $request,$id){

        $title="Purchase Details";
        $active='purchase_details';
        $user = Auth::user();
        $b=CustomerBooking::where('id',$id)->first();
     
        if(!$b){
            abort(404);
        }
        $type=$b->type;
        if($type=="property"){
            $booking   = CustomerBooking::with('property.images')->where('id',$id)->first();
        }else if($type=="car"){
            $booking   = CustomerBooking::with('car.images')->where('id',$id)->first();
        }else if($type=="yatch"){
            $booking   = CustomerBooking::with('yatch.images')->where('id',$id)->first();
        }else{
            $booking   = CustomerBooking::with('watch.images')->where('id',$id)->first();
        }
        /* */
         $property_id=$b->property_id;
         if ($type == "property") {
           
            $details = Property::select(['user_id','property_id', 'property_amenities', 'property_name', 'property_price', 'offer_price', 'property_desc','latitude','longitude'])->with(['images' => function ($q) {
                $q->where('property_type', 'property');
            }])->where('property_id', $property_id)->first();
            
            $specifications = app('App\Http\Controllers\Frontend\FrontendController')->real_estate_spec($id);
        } else  if ($type == "watch") {
          
            $details = Watch::select(['user_id','id', 'title_en', 'price', 'offer_price', 'description_eng as description'])->with(['images' => function ($q) {
                $q->where('property_type', 'watch');
            }])->where('id', $property_id)->first();
            $specifications = app('App\Http\Controllers\Frontend\FrontendController')->watch_spec($property_id);

        } else  if ($type == "yacht") {
          
            $details = Yacht::select(['id','user_id', 'title_en', 'price', 'offer_price', 'description_eng as description','user_id'])->with(['images' => function ($q) {
                $q->where('property_type', 'yacht');
            }])->where('id', $property_id)->first();
            $specifications = app('App\Http\Controllers\Frontend\FrontendController')->yacht_spec($property_id);
        } else  if ($type == "car") {
          
            $details = Car::select(['id','user_id', 'title_en', 'price', 'offer_price', 'description_eng as description'])->with(['images' => function ($q) {
                $q->where('property_type', 'car');
            }])->where('id', $property_id)->first();
            $specifications = app('App\Http\Controllers\Frontend\FrontendController')->car_spec($property_id);
        } else {
            abort(404);
        }
      
       
        if (!empty($details)) {
            if ($details->user_id) {
                $vendor = Users::where('id', $details->user_id)->first();
                $details->seller_email = $vendor->email;
                $details->seller_phone = $vendor->phone_number;
            } else {
                $details->seller_email = '-';
                $details->seller_phone = '-';
            }
            unset($details->user_id);
        }

       
        return view('frontend.profile.admin_dashboard',compact('booking','type','title','active','details', 'specifications'));
    }


}
