<?php

namespace App\Http\Controllers\Admin;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Facades\Hash;
use App\Models\Service;
use App\Models\ServiceType;
use App\Models\ServiceRates;


class ServiceController extends Controller
{
    public function index(Request $request){
        $services = Service::with('servicetype')->orderBy('sort_order','desc')->get();
        if($request->type){
            $services = Service::with('servicetype')->where('service_type_id',$request->type )->orderBy('sort_order','desc')->get();
        }
        return view('admin.services.index', compact('services'));
    }

    public function create(Request $request){
        $page_title = "Add New Service";
        $service = new Service();
        $service->status     = 1;
        $service->service_type = 'single';
        $service->service_type_id = $request->type;
        $service_types = ServiceType::where('status', 1)->withCount('childrens')->orderBy('sort_order','desc')->get();
        return view('admin.services.form', compact('page_title','service','service_types'));
    }
    public function edit(Request $request, $id){
        $page_title = "Update Service";
        $service = Service::with('rates')->where("id", $id)->first();
        $service_types = ServiceType::where('status', 1)->withCount('childrens')->orderBy('sort_order','desc')->get();
        return view('admin.services.form', compact('page_title','service','service_types'));
    }

    public function save(Request $request){

        if($request->id != null){
            $service = Service::find($request->id);
        }else{
            $service = new Service();
        }
        $service->status                = $request->status == 1 ? 1 : 0;
        $service->price                 = $request->price;
        $service->service_type_id       = $request->service_type_id;
        $service->service_type          = $request->service_type;

        $service->sort_order    = $request->sort_order;
        $service->name_en       = $request->name_en;
        $service->name_ar       = $request->name_ar;

        $service->desc_en       = $request->desc_en;
        $service->desc_ar       = $request->desc_ar;

        if($request->file("image")){
            $response = image_upload($request,'service','image');
            if($response['status']){
                $service->image = $response['link'];
            }
        }
        $service->save();
        if($request->rates){
            ServiceRates::where('service_id',$service->id)->delete();
            foreach ($request->rates as $key => $rate) {
                $rate_add = new ServiceRates();
                $rate_add->status               = 1;
                $rate_add->service_id           = $service->id;
                $rate_add->price                = isset($rate['price']) ? $rate['price'] : null;
                $rate_add->service_time         = isset($rate['service_time']) ? $rate['service_time'] : null;
                $rate_add->desc_en              = isset($rate['desc_en']) ? $rate['desc_en'] : null;
                $rate_add->desc_ar              = isset($rate['desc_ar']) ? $rate['desc_ar'] : null;
                $rate_add->save();
            }
        }
        return redirect()->route('admin.services')->with('message', 'Record has been saved successfully');
    }

    public function delete(Request $request){
        $record = Service::find($request->id);
        if($record){
            ServiceRates::where('service_id',$record->id)->delete();
            $record->delete();
            return response()->json(['success' => true, 'message' => "Record has been delete successfully"]);
        } 
        return response()->json(['success' => false, 'message' => "Something went wrong."]);
    }

}
