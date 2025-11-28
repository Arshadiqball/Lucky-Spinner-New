<?php

namespace App\Http\Controllers\Admin;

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

class VendorController extends Controller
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
        $vendors = Users::withCount('staff')->whereNull('providers_id')->where('user_type','vendor')->orderBy('created_at','desc')->get();
        if($request->id != null){
            $vendors = Users::withCount('staff')->where('providers_id',$request->id)->whereNull('providers_id')->where('user_type','vendor')->orderBy('created_at','desc')->get();
        }
        return view('admin.vendors.index', compact('vendors'));
    }
     public function vendors_staff(Request $request,$id){
        $provider = Users::where('user_type','vendor')->where('id',$request->id)->first();
        $all_staff = Users::where('providers_id',$id)->with('provider')->where('user_type','vendor')->orderBy('created_at','desc')->get();
        return view('admin.vendors.staff', compact('all_staff','provider'));
    }

    public function create(Request $request){
        $page_title = "New Vendor";
        $vendor = new Users();
        $vendor->status = 1;

        $user_service_type  = explode(',', $vendor->user_service_type);
        $countries      = Country::orderBy('country_id','desc')->where('country_status',1)->get();
        $cities         = City::orderBy('id','desc')->get();
        $areas          = Area::orderBy('id','desc')->get();

        // $stores = VendorStore::orderBy('created_at','desc')->get();
        return view('admin.vendors.form', compact('page_title','vendor','user_service_type','countries','cities','areas'));
    }
    public function edit(Request $request, $id){
        $page_title = "Update Vendor";
        $vendor = Users::where('user_type','vendor')->where("id", $id)->first();

        $user_service_type  =  explode(',', $vendor->user_service_type);
        $countries      = Country::orderBy('country_id','desc')->where('country_status',1)->get();
        $cities         = City::orderBy('id','desc')->get();
        $areas          = Area::orderBy('id','desc')->get();
        // $stores = VendorStore::orderBy('created_at','desc')->get();
        return view('admin.vendors.form', compact('page_title','vendor','user_service_type','countries','cities','areas'));
    }

    public function save(Request $request){

        $validator = $this->validator($request->all());

        if ($validator->fails()) {
            $errors = $validator->messages();
            return redirect()->back()->with('error', $errors->first());
        }
        
        if($request->id != null){
            $vendor = Users::where('user_type','vendor')->where('id',$request->id)->first();
        }else{
            $vendor = new Users();
        }
        if($request->providers_id){
            $vendor->providers_id  = $request->providers_id;
        }
        $vendor->country_id        = $request->country_id;
        $vendor->city_id           = $request->city_id;

        if($request->user_service_type){
            $vendor->user_service_type = implode(',', $request->user_service_type);
        }
        if($request->user_areas){
            $vendor->user_areas        = implode(',', $request->user_areas);
        }

        $vendor->first_name        = $request->first_name;
        $vendor->last_name         = $request->last_name;
        $vendor->name              = $request->first_name. ' ' .$request->last_name;
        $vendor->company_name      = $request->company_name;
        $vendor->wallet_address      = $request->wallet_address;

        $vendor->user_type         = 'vendor';
        $vendor->email             = $request->email; 

        if($request->password){
            $vendor->password          =  Hash::make($request->password);
        }       
        $vendor->gender            = $request->gender;
        $vendor->status            = $request->status == 1 ? 1 : 0;
        $vendor->phone_number      = $request->phone_number;
        $vendor->email_verified    = 1;
        $vendor->passport_id      = $request->passport_id;
        $vendor->emirates_id      = $request->emirates_id;
        $vendor->commission      = $request->commission;
        
        if($request->file("image")){
            $response = image_upload($request,'vendors','image');
            if($response['status']){
                 $vendor->image = $response['link'];

            }
        }
        if($request->file("trade_license")){
            $response = image_upload($request,'vendors','trade_license');
            if($response['status']){
                 $vendor->trade_license = $response['link'];

            }
        }
        $vendor->save();
        if($request->providers_id){
            return redirect()->route('admin.vendors_staff',$request->providers_id)->with('message', 'Record has been saved successfully');
        }
        return redirect()->route('admin.vendors')->with('message', 'Record has been saved successfully');
    }
     public function toggle_vendors_status(Request $request)
    {

        $user = Users::where('user_type','vendor')->where('id',$request->id)->first();
        if($user){
            $user->status = $user->status == 1 ? 0 : 1;
            if($user->save()){
                return response()->json(['status' => 1, 'message' => 'Satatus has been updated.']);
            }
        }
        return response()->json(['status' => 0, 'message' => 'Unable to update status.']);
    }

    public function delete(Request $request){
        $record = Users::where('user_type','vendor')->where('id',$request->id)->first();
        if($record){
            $record->delete();
            return response()->json(['success' => true, 'message' => "Record has been delete successfully"]);
        } 
        return response()->json(['success' => false, 'message' => "Something went wrong."]);
    }

}
