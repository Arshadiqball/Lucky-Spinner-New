<?php

namespace App\Http\Controllers\Admin;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;
use App\Models\CarExtras;

class CarExtrasController extends Controller
{
    public function index(Request $request){
        $car_extra = CarExtras::orderBy('sort_order','desc')->get();
        return view('admin.car_extras.index', compact('car_extra'));
    }

    public function create(Request $request){
        $page_title = "Add New Property Type";
        $car_extra = new CarExtras();
        return view('admin.car_extras.form', compact('page_title','car_extra'));
    }
    public function edit(Request $request, $id){
        $page_title = "Update Property Type";
        $car_extra = CarExtras::where("id", $id)->first();
        return view('admin.car_extras.form', compact('page_title','car_extra'));
    }

    public function save(Request $request){
        
        if($request->id != null){
            $car_extra = CarExtras::find($request->id);
        }else{
            $car_extra = new CarExtras();
        }
        $car_extra->status     = $request->status == 1 ? 1 : 0;
        $car_extra->sort_order  = $request->sort_order;
        $car_extra->name_en = $request->name_en;
        $car_extra->name_ar = $request->name_ar;

        $car_extra->save();
        return redirect()->route('admin.car_extras')->with('message', 'Record has been saved successfully');
    }

    public function delete(Request $request){
        $record = CarExtras::find($request->id);
        if($record){
            $record->delete();
            return response()->json(['success' => true, 'message' => "Record has been delete successfully"]);
        } 
        return response()->json(['success' => false, 'message' => "Something went wrong."]);
    }

}
