<?php

namespace App\Http\Controllers\Admin;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Facades\Hash;
use App\Models\Service;
use App\Models\ServiceRates;


class ServiceRateController extends Controller
{
    public function index(Request $request){
        $rates = ServiceRates::with('service')->orderBy('id','desc')->get();
        if($request->id){
            $rates = ServiceRates::with('service')->where('service_id',$request->id)->orderBy('id','desc')->get();
        }
        return view('admin.service_rates.index', compact('rates'));
    }

    public function create(Request $request){
        $page_title = "Add New Service Rate";
        $rate = new ServiceRates();
        $rate->status     = 1;
        $services = Service::orderBy('sort_order','desc')->get();
        return view('admin.service_rates.form', compact('page_title','rate','services'));
    }
    public function edit(Request $request, $id){
        $page_title = "Update Service Rate";
        $rate = ServiceRates::where("id", $id)->first();
        $services = Service::orderBy('sort_order','desc')->get();
        return view('admin.service_rates.form', compact('page_title','rate','services'));
    }

    public function save(Request $request){
        // dd($request->all());
        if($request->id != null){
            $rate = ServiceRates::find($request->id);
        }else{
            $rate = new ServiceRates();
        }
        $rate->status                = $request->status == 1 ? 1 : 0;
        $rate->service_id                 = $request->service_id;
        $rate->price                 = $request->price;
        $rate->service_time       = $request->service_time;
        $rate->desc_en       = $request->desc_en;
        $rate->desc_ar       = $request->desc_ar;
       
        $rate->save();
        return redirect()->route('admin.rates')->with('message', 'Record has been saved successfully');
    }

    public function delete(Request $request){
        $record = ServiceRates::find($request->id);
        if($record){
            $record->delete();
            return response()->json(['success' => true, 'message' => "Record has been delete successfully"]);
        } 
        return response()->json(['success' => false, 'message' => "Something went wrong."]);
    }

}
