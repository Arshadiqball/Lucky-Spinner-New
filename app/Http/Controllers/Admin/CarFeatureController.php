<?php

namespace App\Http\Controllers\Admin;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;
use App\Models\CarFeatures;

class CarFeatureController extends Controller
{
    public function index(Request $request){
        $car_feature = CarFeatures::orderBy('sort_order','desc')->get();
        return view('admin.car_features.index', compact('car_feature'));
    }

    public function create(Request $request){
        $page_title = "Add New Property Type";
        $car_feature = new CarFeatures();
        return view('admin.car_features.form', compact('page_title','car_feature'));
    }
    public function edit(Request $request, $id){
        $page_title = "Update Property Type";
        $car_feature = CarFeatures::where("id", $id)->first();
        return view('admin.car_features.form', compact('page_title','car_feature'));
    }

    public function save(Request $request){
        
        if($request->id != null){
            $car_feature = CarFeatures::find($request->id);
        }else{
            $car_feature = new CarFeatures();
        }
        $car_feature->status     = $request->status == 1 ? 1 : 0;
        $car_feature->sort_order  = $request->sort_order;
        $car_feature->name_en = $request->name_en;
        $car_feature->name_ar = $request->name_ar;

        $car_feature->save();
        return redirect()->route('admin.car_features')->with('message', 'Record has been saved successfully');
    }

    public function delete(Request $request){
        $record = CarFeatures::find($request->id);
        if($record){
            $record->delete();
            return response()->json(['success' => true, 'message' => "Record has been delete successfully"]);
        } 
        return response()->json(['success' => false, 'message' => "Something went wrong."]);
    }

}
