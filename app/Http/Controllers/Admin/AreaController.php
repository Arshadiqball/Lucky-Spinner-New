<?php

namespace App\Http\Controllers\Admin;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Facades\Hash;
use App\Models\City;
use App\Models\Area;

class AreaController extends Controller
{
    public function index(Request $request){
        $areas = Area::with('city')->orderBy('id','desc')->get();
        if($request->id){
            $areas = Area::with('city')->where('city_id',$request->id)->orderBy('id','desc')->get();
        }
        return view('admin.areas.index', compact('areas'));
    }

    public function create(Request $request){
        $page_title = "Add New Area";
        $area = new Area();
        $area->status     = 1;
        $cities = City::orderBy('id','desc')->get();
        return view('admin.areas.form', compact('page_title','area','cities'));
    }
    public function edit(Request $request, $id){
        $page_title = "Update Area";
        $area = Area::where("id", $id)->first();
        $cities = City::orderBy('id','desc')->get();
        return view('admin.areas.form', compact('page_title','area','cities'));
    }

    public function save(Request $request){

        if($request->id != null){
            $area = Area::find($request->id);
        }else{
            $area = new Area();
        }
        $area->status                   = $request->status == 1 ? 1 : 0;
        $area->is_featured                   = $request->is_featured == 1 ? 1 : 0;
        $area->city_id                  = $request->city_id;
        $area->name_en           = $request->name_en;
        $area->name_ar           = $request->name_ar;

        if($request->file("banner_image")){
            $response = image_upload($request,'area');
            if($response['status']){
                $area->banner_image = $response['link'];
            }
        }
       
        $area->save();
        return redirect()->route('admin.areas')->with('message', 'Record has been saved successfully');
    }

    public function delete(Request $request){
        $record = Area::find($request->id);
        if($record){
            $record->delete();
            return response()->json(['success' => true, 'message' => "Record has been delete successfully"]);
        } 
        return response()->json(['success' => false, 'message' => "Something went wrong."]);
    }

}
