<?php

namespace App\Http\Controllers\Admin;

use App\Http\Controllers\Controller;
use App\Models\Amenity;
use App\Models\Article;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;
use App\Models\Property;
use App\Models\VehicleType;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Facades\Hash;
use App\Models\AdminUser;
use App\Models\VehicleCategory;
use App\Models\VendorStore;

class StoreController extends Controller
{
    public function index(Request $request){
        $stores = VendorStore::orderBy('created_at','desc')->get();
        return view('admin.stores.index', compact('stores'));
    }

    public function create(Request $request){
        $page_title = "New Vendor Store";
        $store = new VendorStore();
        $store->status = 1;
        return view('admin.stores.form', compact('page_title','store'));
    }
    public function edit(Request $request, $id){
        $page_title = "Update Store";
        $store = VendorStore::where("id", $id)->first();
        return view('admin.stores.form', compact('page_title','store'));
    }
    public function view(Request $request, $id){
        $page_title = "Update Store";
        $category = VendorStore::where("id", $id)->first();
        return view('admin.stores.form', compact('page_title','category'));
    }

    public function save(Request $request){
        
        if($request->id != null){
            $store = VendorStore::find($request->id);
        }else{
            $store = new VendorStore();
        }
        $store->status          = $request->status == 1 ? 1 : 0;
        $store->title_en        = $request->title_en;
        $store->title_ar        = $request->title_ar;
        $store->email           = $request->email;
        $store->phone           = $request->phone;
        
        $store->address         = $request->address;
        $store->street          = $request->street;
        $store->location        = $request->location;
        $lat = "";
        $long = ""; 
        if($request->location){
            $location = explode(",",$request->location);
            $lat = $location[0];
            $long = $location[1]; 
        }

        $store->latitude        = $lat;
        $store->longitude       = $long;

        $store->about_store_en     = $request->about_store_en;
        $store->about_store_ar     = $request->about_store_ar;

        if($request->file("banner_image")){
            $response = image_upload($request,'stores','banner_image');
            if($response['status']){
                $store->banner_image = $response['link'];
            }
        }
        if($request->file("image_icon")){
            $response = image_upload($request,'stores','image_icon');
            if($response['status']){
                $store->image_icon = $response['link'];
            }
        }
        $store->save();
        return redirect()->route('admin.stores')->with('message', 'Record has been saved successfully');
    }
}
