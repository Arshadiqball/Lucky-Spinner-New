<?php

namespace App\Http\Controllers\Admin;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;
use App\Models\PropertyMaster;

class CarPropertyController extends Controller
{
    public function index(Request $request,$type){
        $property_types = PropertyMaster::where('property_type',$type)->orderBy('sort_order','desc')->get();
        return view('admin.car_property_type.index', compact('property_types','type'));
    }

    public function create(Request $request,$type){
        $page_title = "Add New Property Type";
        $property_type = new PropertyMaster();
        return view('admin.car_property_type.form', compact('page_title','property_type','type'));
    }
    public function edit(Request $request,$type, $id){
        $page_title = "Update Property Type";
        $property_type = PropertyMaster::where("id", $id)->first();
        return view('admin.car_property_type.form', compact('page_title','property_type','type'));
    }

    public function save(Request $request){
        
        if($request->id != null){
            $property_type = PropertyMaster::find($request->id);
        }else{
            $property_type = new PropertyMaster();
        }
        $property_type->status     = $request->status == 1 ? 1 : 0;
        $property_type->sort_order  = $request->sort_order;
        $property_type->name_en = $request->name_en;
        $property_type->name_ar = $request->name_ar;
        $property_type->property_type = $request->property_type;

        $property_type->save();
        return redirect()->route('admin.property_master',$request->property_type)->with('message', 'Record has been saved successfully');
    }

    public function delete(Request $request){
        $record = PropertyMaster::find($request->id);
        if($record){
            $record->delete();
            return response()->json(['success' => true, 'message' => "Record has been delete successfully"]);
        } 
        return response()->json(['success' => false, 'message' => "Something went wrong."]);
    }

}
