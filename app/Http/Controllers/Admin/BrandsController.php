<?php

namespace App\Http\Controllers\Admin;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;
use App\Models\VehicleCategory;
use App\Models\Brands;

class BrandsController extends Controller
{
    public function index(Request $request){
        
        $categories = Brands::orderBy('id','desc')->get();
        return view('admin.brands.index', compact('categories'));
    }

    public function create(Request $request){
        $page_title = "Add New Brands";
        $brands = new Brands();
        $vehicle_category = VehicleCategory::orderBy('sort_order','desc')->get();
        return view('admin.brands.form', compact('page_title','brands','vehicle_category'));
    }
    public function edit(Request $request, $id){
        $page_title = "Update Brands";
        $brands = Brands::where("id", $id)->first();
        $vehicle_category = VehicleCategory::orderBy('sort_order','desc')->get();
        return view('admin.brands.form', compact('page_title','brands','vehicle_category'));
    }

    public function save(Request $request){
        
        if($request->id != null){
            $brands = Brands::find($request->id);
        }else{
            $brands = new Brands();
        }
        if(is_array($request->vehicle_type_id)){
            foreach($request->vehicle_type_id as $row){
                  $brands = new Brands();
                   $brands->status     = $request->status == 1 ? 1 : 0;
                   $brands->sort_order     = $request->sort_order;
                   $brands->name_en = $request->name_en;
                   $brands->name_ar = $request->name_ar;
                   $brands->vehicle_type_id = $row;
                   $brands->save();
                
                 }
        }else{
        $brands->status     = $request->status == 1 ? 1 : 0;
        $brands->sort_order     = $request->sort_order;
        $brands->name_en = $request->name_en;
        $brands->name_ar = $request->name_ar;
        $brands->vehicle_type_id = $request->vehicle_type_id;
        $brands->save();
        }
     

        // if($request->file("brand_logo")){
        //     $response = image_upload($request,'brands','brand_logo');
        //     if($response['status']){
        //         $brands->brand_logo = $response['link'];
        //     }
        // }
        
        return redirect()->route('admin.brands')->with('message', 'Record has been saved successfully');
    }

    public function delete(Request $request){
        $record = Brands::find($request->id);
        if($record){
            $record->delete();
            return response()->json(['success' => true, 'message' => "Record has been delete successfully"]);
        } 
        return response()->json(['success' => false, 'message' => "Something went wrong."]);
    }

}
