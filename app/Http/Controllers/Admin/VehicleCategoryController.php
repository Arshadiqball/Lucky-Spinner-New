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
use App\Models\PropertyImage;

class VehicleCategoryController extends Controller
{
    public function index(Request $request){
        $categories = VehicleCategory::orderBy('sort_order','desc')->get();
        return view('admin.vehicle_category.index', compact('categories'));
    }

    public function create(Request $request){
        $page_title = "Add New Car Category";
        $category = new VehicleCategory();
        $category->status = 1;
        return view('admin.vehicle_category.form', compact('page_title','category'));
    }
    public function edit(Request $request, $id){
        $page_title = "Update Car Category";
        $category = VehicleCategory::where("id", $id)->first();
        return view('admin.vehicle_category.form', compact('page_title','category'));
    }

    public function save(Request $request){
        
        if($request->id != null){
            $category = VehicleCategory::find($request->id);
        }else{
            $category = new VehicleCategory();
        }
        $category->status     = $request->status == 1 ? 1 : 0;
        $category->sort_order     = $request->sort_order;
        $category->name_en = $request->name_en;
        $category->name_ar = $request->name_ar;

        if($request->file("banner_image")){
            $response = image_upload($request,'category');
            if($response['status']){
                $category->banner_image = $response['link'];
            }
        }
        $category->save();
        return redirect()->route('admin.car_categories')->with('message', 'Record has been saved successfully');
    }

    public function delete(Request $request){
        $record = VehicleCategory::find($request->id);
        if($record){
            $record->delete();
            return response()->json(['success' => true, 'message' => "Record has been delete successfully"]);
        } 
        return response()->json(['success' => false, 'message' => "Something went wrong."]);
    }

}
