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
use App\Models\PropertyType;
use App\Models\PropertyImage;

class PropertyTypeController extends Controller
{
    public function index(Request $request){
        $property_types = PropertyType::orderBy('sort_order','desc')->get();
        return view('admin.property_type.index', compact('property_types'));
    }

    public function create(Request $request){
        $page_title = "Add New Property Type";
        $property_type = new PropertyType();
        return view('admin.property_type.form', compact('page_title','property_type'));
    }
    public function edit(Request $request, $id){
        $page_title = "Update Property Type";
        $property_type = PropertyType::where("id", $id)->first();
        return view('admin.property_type.form', compact('page_title','property_type'));
    }

    public function save(Request $request){
        
        if($request->id != null){
            $property_type = PropertyType::find($request->id);
        }else{
            $property_type = new PropertyType();
        }
        $property_type->status     = $request->status == 1 ? 1 : 0;
        $property_type->sort_order  = $request->sort_order;
        $property_type->name_en = $request->name_en;
        $property_type->name_ar = $request->name_ar;

        if($request->file("banner_image")){
            $response = image_upload($request,'prperty_type');
            if($response['status']){
                $property_type->banner_image = $response['link'];
            }
        }
        $property_type->save();
        return redirect()->route('admin.property_types')->with('message', 'Record has been saved successfully');
    }

    public function delete(Request $request){
        $record = PropertyType::find($request->id);
        if($record){
            $record->delete();
            return response()->json(['success' => true, 'message' => "Record has been delete successfully"]);
        } 
        return response()->json(['success' => false, 'message' => "Something went wrong."]);
    }

}
