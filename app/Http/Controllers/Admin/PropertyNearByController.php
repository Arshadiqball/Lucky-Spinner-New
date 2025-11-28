<?php

namespace App\Http\Controllers\Admin;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Facades\Hash;
use App\Models\Property;
use App\Models\Area;
use App\Models\PropertyNearBy;

class PropertyNearByController extends Controller
{
    public function index(Request $request){
        $property_nearby_areas = PropertyNearBy::with('property','area')->orderBy('id','desc')->get();
        if($request->id){
            $property_nearby_areas = PropertyNearBy::with('property','area')->where('property_id',$request->id)->orderBy('id','desc')->get();
        }
        return view('admin.property_nearby.index', compact('property_nearby_areas'));
    }

    public function create(Request $request){
        $page_title = "Add New NearBy Area";
        $area               = new PropertyNearBy();
        $area->status       = 1;
        $properties         = Property::orderBy('property_id','desc')->get();
        $areas              = Area::where('status',1)->get();
        return view('admin.property_nearby.form', compact('page_title','area','properties','areas'));
    }
    public function edit(Request $request, $id){
        $page_title         = "Update NearBy Area";
        $area               = PropertyNearBy::with('area')->where("id", $id)->first();
        $properties         = Property::orderBy('property_id','desc')->get();
        $areas              = Area::where('status',1)->get();
        return view('admin.property_nearby.form', compact('page_title','area','properties','areas'));
    }

    public function save(Request $request){

        if($request->id != null){
            $area = PropertyNearBy::find($request->id);
        }else{
            $area = new PropertyNearBy();
        }
        $area->status                   = $request->status == 1 ? 1 : 0;
        $area->property_id              = $request->property_id;
        $area->area_id                  = $request->area_id;
        $area->to_time                  = $request->to_time;
       
        $area->save();
        return redirect()->route('admin.property_nearby_areas')->with('message', 'Record has been saved successfully');
    }

    public function delete(Request $request){
        $record = PropertyNearBy::find($request->id);
        if($record){
            $record->delete();
            return response()->json(['success' => true, 'message' => "Record has been delete successfully"]);
        } 
        return response()->json(['success' => false, 'message' => "Something went wrong."]);
    }

}
