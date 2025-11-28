<?php

namespace App\Http\Controllers\Admin;

use App\Http\Controllers\Controller;
use App\Models\Amenity;
use App\Models\Article;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;
use App\Models\Property;
use App\Models\VehicleCategory;
use App\Models\VehicleType;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Facades\Hash;
use App\Models\AdminUser;
use App\Models\ServiceType;

class ServiceTypeController extends Controller
{
    public function index(Request $request){
        $service_types = ServiceType::with('parent')->withCount('childrens')->orderBy('sort_order','desc')->get();
        return view('admin.service_type.index', compact('service_types'));
    }

    public function create(Request $request){
        $page_title = "Add New Service Type";
        $service_type = new ServiceType();
        $service_type->status     = 1;
        $all_types = ServiceType::orderBy('sort_order','desc')->get();
        return view('admin.service_type.form', compact('page_title','service_type','all_types'));
    }
    public function edit(Request $request, $id){
        $page_title = "Update Service Type";
        $service_type = ServiceType::where("id", $id)->first();
        $all_types = ServiceType::orderBy('sort_order','desc')->whereNotIn('id',[$id])->get();
        return view('admin.service_type.form', compact('page_title','service_type','all_types'));
    }

    public function save(Request $request){

        if($request->id != null){
            $service_type = ServiceType::find($request->id);
        }else{
            $service_type = new ServiceType();
        }
        $service_type->parent_id     = $request->parent_id;
        $service_type->status     = $request->status == 1 ? 1 : 0;
        $service_type->sort_order  = $request->sort_order;
        $service_type->name_en = $request->name_en;
        $service_type->name_ar = $request->name_ar;
        $service_type->desc_en = $request->desc_en;
        $service_type->desc_ar = $request->desc_ar;

        if($request->file("thumbnail")){
            $response = image_upload($request,'service_type','thumbnail');
            if($response['status']){
                $service_type->thumbnail = $response['link'];
            }
        }
        if($request->file("icon")){
            $response = image_upload($request,'service_type','icon');
            if($response['status']){
                $service_type->icon = $response['link'];
            }
        }
        $webImage_array = [];
        $appImage_array = [];

        if($request->webImage){
            foreach ($request->webImage as $key => $value) {
                $response = file_save($value,'service_type');
                if($response['status']){
                    $webImage_array[] = $response['link'];
                }
            }
            $service_type->webimage_array            = json_encode($webImage_array);
        }
        if($request->appImage){
            foreach ($request->appImage as $key => $value) {
                $response = file_save($value,'service_type');
                if($response['status']){
                    $appImage_array[] = $response['link'];
                }
            }
            $service_type->appimage_array            = json_encode($appImage_array);
        }
        $work_array = [];
         if($request->work){
            foreach ($request->work as $key => $work) {
                $work_a = [
                    'work_title' => $work['work_title'],
                    'work_decription' => $work['work_decription']
                ];
                if(isset($work['work_image'])){
                    $response = file_save($work['work_image'],'service_type');
                    if($response['status']){
                        $work_a['work_image'] = $response['link'];
                    }
                }
                $work_array[]            = $work_a;
            }
            $service_type->work_details_array            = json_encode($work_array);

        }

        if($request->file("banner_image")){
            $response = image_upload($request,'service_type','banner_image');
            if($response['status']){
                $service_type->banner_image = $response['link'];
            }
        }
        

        $service_type->price                     = $request->price;

        $service_type->safty_array               = json_encode($request->safty_array);
        $service_type->notes_array               = json_encode($request->notes_array);


        $service_type->slug_custom_url              = $request->slug_custom_url;
        $service_type->meta_title                   = $request->meta_title;
        $service_type->meta_keyword                 = $request->meta_keyword;
        $service_type->meta_description             = $request->meta_description;


        $service_type->save();
        return redirect()->route('admin.service_types')->with('message', 'Record has been saved successfully');
    }

    public function delete(Request $request){
        $record = ServiceType::find($request->id);
        if($record){
            $record->delete();
            return response()->json(['success' => true, 'message' => "Record has been delete successfully"]);
        } 
        return response()->json(['success' => false, 'message' => "Something went wrong."]);
    }

}
