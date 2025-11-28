<?php

namespace App\Http\Controllers\Frontend;

use App\Http\Controllers\Controller;
use Illuminate\Support\Facades\Validator;
use Illuminate\Validation\Rule;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Facades\Hash;
use App\Models\AdminUser;
use App\Models\VendorStore;
use App\Models\Users;

use App\Models\ServiceType;
use App\Models\Country;
use App\Models\City;
use App\Models\Area;

class StaffController extends Controller
{
    protected function validator(array $data)
    {
        return Validator::make($data, [
            // 'name' => ['required', 'string', 'max:255'],
            'email' => ['required', 'string', 'email', 'max:255', Rule::unique('users')->ignore($data['id'])],
            // 'password' => ['required_if:id,==,null','string', 'min:8'],
        ]);

    }

    public function index(Request $request){
        $store_managers = Users::withCount('staff')->whereNull('providers_id')->where('user_type','manager')->orderBy('created_at','desc')->get();
        if($request->id != null){
            $store_managers = Users::withCount('staff')->where('providers_id',$request->id)->whereNull('providers_id')->where('user_type','manager')->orderBy('created_at','desc')->get();
        }
        return view('frontend.provider.staff.index', compact('store_managers'));
    }
     public function managers_staff(Request $request){

        $provider = Users::where('user_type','manager')->where('id',Auth::user()->id)->first();
        $all_staff = Users::where('providers_id',Auth::user()->id)->with('provider')->where('user_type','manager')->orderBy('created_at','desc')->get();
        return view('frontend.provider.staff.index', compact('all_staff','provider'));
    }

    public function create(Request $request){
        $page_title = "New User";
        $user = new Users();
        $user->status = 1;

        $service_types  = ServiceType::where('status', 1)->withCount('childrens')->orderBy('sort_order','desc')->get();
        $countries      = Country::orderBy('country_id','desc')->where('country_id',4)->where('country_language_code',1)->get();
        $cities         = City::orderBy('id','desc')->get();
        $areas          = Area::orderBy('id','desc')->get();
        $service_types  = [];
        $service_areas  = [];
        // $stores = VendorStore::orderBy('created_at','desc')->get();
        return view('frontend.provider.staff.staff_form', compact('page_title','user','service_types','countries','cities','areas','service_types','service_areas'));
    }
    public function edit(Request $request, $id){
        $page_title = "Update User";
        $user = Users::where('user_type','manager')->where("id", $id)->first();

        $service_types  = ServiceType::where('status', 1)->withCount('childrens')->orderBy('sort_order','desc')->get();
        $countries      = Country::orderBy('country_id','desc')->where('country_id',4)->where('country_language_code',1)->get();
        $cities         = City::orderBy('id','desc')->get();
        $areas          = Area::orderBy('id','desc')->get();
        
        $service_types = array_filter(explode(',', $user->user_service_type),'strlen');
        $service_areas = array_filter(explode(',', $user->user_areas),'strlen');

        $service_types  = $service_types ? ServiceType::where('status', 1)->whereIn('id',$service_types)->get() : [];
        $service_areas  = $service_areas ? Area::whereIn('id',$service_areas)->get() : [];
        // $stores = VendorStore::orderBy('created_at','desc')->get();
        return view('frontend.provider.staff.staff_form', compact('page_title','user','service_types','countries','cities','areas','service_types','service_areas'));
    }

    public function save(Request $request){
        $validator = $this->validator($request->all());

        if ($validator->fails()) {
            $errors = $validator->messages();
            return redirect()->back()->with('error', $errors->first());
        }
        
        if($request->id != null){
            $manager = Users::where('user_type','manager')->where('id',$request->id)->first();
        }else{
            $manager = new Users();
        }
        $manager->providers_id      = Auth::user()->id;
        $manager->country_id        = $request->country_id;
        $manager->city_id           = $request->city_id;

        if($request->user_service_type){
            $manager->user_service_type = implode(',', $request->user_service_type);
        }
        if($request->user_areas){
            $manager->user_areas        = implode(',', $request->user_areas);
        }

        $manager->first_name        = $request->first_name;
        $manager->last_name         = $request->last_name;
        $manager->name              = $request->first_name. ' ' .$request->last_name;
        // $manager->company_name      = $request->company_name;

        $manager->location         = $request->location;
        $manager->about_me         = $request->about_me;

        $manager->user_type         = 'manager';
        $manager->email             = $request->email; 

        if($request->password){
            $manager->password          =  Hash::make($request->password);
        }       
        $manager->gender            = $request->gender;
        $manager->status            = $request->status == 1 ? 1 : 0;
        $manager->phone_number      = $request->phone_number;
        $manager->email_verified    = 1;
        $manager->passport_id      = $request->passport_id;
        $manager->emirates_id      = $request->emirates_id;
        
        if($request->file("image")){
            $response = image_upload($request,'managers','image');
            if($response['status']){
                 $manager->image = $response['link'];

            }
        }
        if($request->file("trade_license")){
            $response = image_upload($request,'managers','trade_license');
            if($response['status']){
                 $manager->trade_license = $response['link'];

            }
        }
        $manager->save();
        if($request->providers_id){
            return redirect()->route('provider.staff',$request->providers_id)->with('message', 'Record has been saved successfully');
        }
        return redirect()->route('provider.staff')->with('message', 'Record has been saved successfully');
    }
     public function toggle_staff_status(Request $request)
    {
        $user = Users::where('user_type','manager')->where('id',$request->id)->first();
        if($user){
            $user->status = $user->status == 1 ? 0 : 1;
            if($user->save()){
                return response()->json(['status' => 1, 'message' => 'Satatus has been updated.']);
            }
        }
        return response()->json(['status' => 0, 'message' => 'Unable to update status.']);
    }

    public function delete(Request $request){
        $record = Users::where('user_type','manager')->where('id',$request->id)->first();
        if($record){
            $record->delete();
            return response()->json(['success' => true, 'message' => "Record has been delete successfully"]);
        } 
        return response()->json(['success' => false, 'message' => "Something went wrong."]);
    }

}
