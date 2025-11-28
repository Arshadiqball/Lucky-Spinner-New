<?php

namespace App\Http\Controllers\Frontend;

use App\Http\Controllers\Controller;
use Illuminate\Support\Facades\Hash;
use App\Models\HomeModel;
use App\Models\Property;
use App\Models\Watch;
use App\Models\Car;
use App\Models\yacht;
use App\Models\PropertyImage;
use App\Models\Wishlist;
use App\Models\CustomerBooking;
use App\Models\ContactUsQueries;
use App\Models\RatingReview;
use App\Models\Users;
use DB;
use Auth;
use Illuminate\Http\Request;
use Validator;
use App\Models\ServiceType;
use App\Models\Country;
use App\Models\City;
use App\Models\Area;

class ProfileController extends Controller
{
    public function dashboard(Request $request){
        if(Auth::user()->user_type == 'admin'){
            return redirect()->route('admin.dashboard');
        }
        $title="My profile";
        $active='profile';
        $user = Auth::user();
        $countries      = Country::orderBy('country_id','desc')->where('country_status',1)->get();
          $cities         = City::where('country_id',$user->country_id)->where('status',1)->orderBy('city_name_en','asc')->get();
        return view('frontend.profile.dashboard',compact('countries','cities','title','active'));
    }
    public function profile(Request $request){
        $user = Auth::user();
            $countries      = Country::orderBy('country_id','desc')->where('country_status',1)->get();
            $cities         = City::where('country_id',$user->country_id)->where('status',1)->orderBy('city_name_en','asc')->get();
          
        return view('frontend.profile.profile',compact('user','countries','cities'));
    }
    public function update_profile(Request $request){

        $user =  Auth::user();
        $count=Users::where(function($query) use($request){
            $query->where('email',$request->email)->orWhere('user_email',$request->email);
        })->where('id','!=',Auth::user()->id)->get()->count();
        if($count){
            return redirect()->back()->with('error','Email already registered for another user.');
        }
          if(filter_var($user->email,FILTER_VALIDATE_EMAIL)){
            $user->email         = $request->email;
        }
        $user->name             = $request->first_name.' '.$request->last_name;
        $user->first_name       = $request->first_name;
        $user->last_name        = $request->last_name;
        $user->phone_number     = $request->phone_number;
        $user->city_id         =   $request->city_id;
        $user->country_id         = $request->country_id;
        $user->user_email         = $request->email;
        $user->dial_code         = $request->dial_code;

        $user_type = 'user';
        

        if($request->file("image")){
            $response = image_upload($request,$user_type,'image');
            if($response['status']){
                $user->image = $response['link'];
            }
        }

        if($user->save()){
            return redirect()->back()->with('message','Your profile has been updated successfully.');
        }
        return redirect()->back()->with('error','Unable to update profile.');
    }

    public function my_bookings(Request $request){


        $user = Auth::user();
        $title="Purchase";
        $active='purchase';
        $my_bookings['realestate']   = CustomerBooking::with('property.images')->where(['user_id'=>$user->id,'type'=>'property'])->get();
        $my_bookings['car']   = CustomerBooking::with('car.images')->where(['user_id'=>$user->id,'type'=>'car'])->get();
        $my_bookings['yacht']   = CustomerBooking::with('yacht.images')->where(['user_id'=>$user->id,'type'=>'yacht'])->get();
        $my_bookings['watch']   = CustomerBooking::with('watch.images')->where(['user_id'=>$user->id,'type'=>'watch'])->get();

        return view('frontend.profile.dashboard',compact('my_bookings','title','active'));
     
    }

    public function transaction(Request $request){


        $user = Auth::user();
        $title="Transactions";
        $active='transaction';
        $my_bookings['realestate']   = CustomerBooking::with('property.images')->where(['user_id'=>$user->id,'type'=>'property'])->get();
        $my_bookings['car']   = CustomerBooking::with('car.images')->where(['user_id'=>$user->id,'type'=>'car'])->get();
        $my_bookings['yacht']   = CustomerBooking::with('yacht.images')->where(['user_id'=>$user->id,'type'=>'yacht'])->get();
        $my_bookings['watch']   = CustomerBooking::with('watch.images')->where(['user_id'=>$user->id,'type'=>'watch'])->get();

        return view('frontend.profile.dashboard',compact('my_bookings','title','active'));
     
    }
    public function my_booking_view(Request $request,$id){

        $title="Purchase Details";
        $active='purchase_details';
        $user = Auth::user();
        $b=CustomerBooking::where('user_id',$user->id)->where('id',$id)->first();
        
        if(!$b){
            abort(404);
        }
        $type=$b->type;
        if($type=="property"){
            $booking   = CustomerBooking::with('property.images')->where('user_id',$user->id)->where('id',$id)->first();
        }else if($type=="car"){
            $booking   = CustomerBooking::with('car.images')->where('user_id',$user->id)->where('id',$id)->first();
        }else if($type=="yatch"){
            $booking   = CustomerBooking::with('yatch.images')->where('user_id',$user->id)->where('id',$id)->first();
        }else{
            $booking   = CustomerBooking::with('watch.images')->where('user_id',$user->id)->where('id',$id)->first();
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

       
        return view('frontend.profile.dashboard',compact('booking','type','title','active','details', 'specifications'));
    }

    public function wishlist(Request $request){
        $user = Auth::user();
        $title="Wishlist";
        $active='wishlist';
        $wishlists['realestate']   = Wishlist::with('property.images')->where(['user_id'=>$user->id,'type'=>'property'])->get();
        $wishlists['car']   = Wishlist::with('car.images')->where(['user_id'=>$user->id,'type'=>'car'])->get();
        $wishlists['yacht']   = Wishlist::with('yacht.images')->where(['user_id'=>$user->id,'type'=>'yacht'])->get();
        $wishlists['watch']   = Wishlist::with('watch.images')->where(['user_id'=>$user->id,'type'=>'watch'])->get();
        if($_SERVER['REMOTE_ADDR']=="103.153.105.105"){
          // dd( $wishlists['car']  );
        }
        return view('frontend.profile.dashboard',compact('wishlists','title','active'));
    }
    
    public function wishlist_remove(Request $request,$id){
        $user = Auth::user();
        $wishlist   = Wishlist::where('user_id',$user->id)->where('id',$id)->first();
        if($wishlist){
            $wishlist->delete();
            return  redirect()->back()->with('message','Item has been removed.');
        }
        return  redirect()->back()->with('error','Unable to remove item.');
    }

    public function change_password(){
        return view('frontend.profile.change_password');
    }
    public function update_password(Request $request){


        $validator = Validator::make($request->all(), [
            'old_password' => ['required', 'string', 'max:255'],
            'password' => ['required', 'string', 'min:8', 'confirmed'],
        ]);
        if ($validator->fails()) {
            return  redirect()->back()->with('error',$validator->messages()->toArray());
        }
        $current_password = Auth::User()->password;

        if(Hash::check($request->old_password, $current_password)){
            $user = Auth::User();
            $user->password = Hash::make($request->new_password);
            $user->save(); 
            return  redirect()->back()->with('message',"Password has been changed successfully");  
        }
        return  redirect()->back()->with('current_password',"Incorrect current password");  
    }
    public function contact(Request $request){
        return view('frontend.contact');
    }
    public function submit_contact(Request $request){

        $contact  = new ContactUsQueries();
        $contact->full_name         = $request->full_name;
        $contact->email         = $request->email;
        $contact->mobile        = $request->mobile;
        $contact->subject       = $request->subject;
        $contact->message       = $request->message;
        
        if($contact->save()){
            return  redirect()->back()->with('message',"Contact query has been submitted successfully");  
        }
         return  redirect()->back()->with('error',"Unable to submit contact Query."); 
    }

    public function about(){
        return view('frontend.about');
    }
    public function page(Request $request,$id){

        $page = \App\Models\Article::where('status',1)->where('id',base64_decode($id))->first();
        return view('frontend.cms_pages',compact('page'));
    }


}
