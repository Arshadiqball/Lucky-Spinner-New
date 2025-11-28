<?php

namespace App\Http\Controllers\Admin;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Facades\Hash;
use App\Models\Country;
use App\Models\City;

class CityController extends Controller
{
    public function index(Request $request){
        $cities = City::with('country')->orderBy('id','desc')->get();
        if($request->id){
            $cities = City::with('country')->where('country_id',$request->id)->orderBy('id','desc')->get();
        }
        return view('admin.cities.index', compact('cities'));
    }

    public function create(Request $request){
        $page_title = "Add New City";
        $city = new City();
        $city->status     = 1;
        $countries = Country::orderBy('country_id','desc')->where('country_status',1)->get();
        return view('admin.cities.form', compact('page_title','city','countries'));
    }
    public function edit(Request $request, $id){
        $page_title = "Update City";
        $city = City::where("id", $id)->first();
        $countries = Country::orderBy('country_id','desc')->where('country_status',1)->get();
        return view('admin.cities.form', compact('page_title','city','countries'));
    }

    public function save(Request $request){

        if( $city = City::where('city_name_en',$request->city_name_en)->where('id','!=',$request->id)->get()->count()){
              return redirect()->route('admin.cities')->with('error', 'Duplicate Entry');
        }
        if($request->id != null){
            $city = City::find($request->id);
        }else{
            $city = new City();
        }
        $city->status                 = $request->status == 1 ? 1 : 0;
        $city->country_id             = $request->country_id;
        $city->city_name_en           = $request->city_name_en;
        $city->city_name_ar           = $request->city_name_ar;

        $city->save();
        return redirect()->route('admin.cities')->with('message', 'City saved successfully');
    }

    public function delete(Request $request){
        $record = City::find($request->id);
        if($record){
            $record->delete();
            return response()->json(['success' => true, 'message' => "Record has been delete successfully"]);
        } 
        return response()->json(['success' => false, 'message' => "Something went wrong."]);
    }

}
