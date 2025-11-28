<?php

namespace App\Http\Controllers\Admin;

use App\Http\Controllers\Controller;
use App\Models\Amenity;
use App\Models\Article;
use Illuminate\Http\Request;
use DB;
use App\Models\Property;
use App\Models\VehicleCategory;
use App\Models\Yacht;
use App\Models\Users;
use Auth;
use Hash;
use App\Models\AdminUser;
use App\Models\YoutubeVideo;
use App\Models\PropertyImage;
use App\Models\YachtExtras;
use App\Models\YachtFeatures;
use App\Models\PropertyMaster;
use App\Models\Brands;
use App\Models\ModelType;

class YachtController extends Controller
{

    public function index(Request $request)
    {
        $yacht = Yacht::orderBy('id', 'desc')->get();
        return view('admin.yacht.index', compact('yacht'));
    }

    public function create(Request $request)
    {
        $page_title = "Add New Yacht";
        $yacht = new Yacht();
        $yacht->status = 1;
        $yacht_makes     = Brands::where(['vehicle_type_id' => 2])->orderBy('name_en', 'asc')->get();
        $vehicle_year  = DB::table('vehicle_year')->where('status', 1)->get();
        $country  = DB::table('country')->where(['country_status' => 1])->get();
        $body_conditions  = DB::table('body_conditions')->where(['status' => 1])->get();
          $properties    =  PropertyMaster::where(['status' => 1, 'property_type' => 'yacht'])->orderBy('sort_order', 'desc')->get();
        $model=$city=[];
        $vendors          = Users::where(['status'=>1,'user_type'=>'vendor'])->where('user_service_type','LIKE','%3%')->get();
        return view('admin.yacht.form', compact(
            'yacht_makes',
            'vendors',
            'vehicle_year',
            'country',
            'body_conditions',
            'properties',
            'page_title',
            'yacht',
            'model',
            'city'
        ));
    }

    public function edit(Request $request, $id)
    {
        $page_title = "Update Yacht";
        $yacht = Yacht::find($id);
        $yacht_makes     = Brands::where(['vehicle_type_id' => 2])->orderBy('name_en', 'asc')->get();
        $vehicle_year  = DB::table('vehicle_year')->where('status', 1)->get();
       $country  = DB::table('country')->where(['country_status' => 1])->get();
        $body_conditions  = DB::table('body_conditions')->where(['status' => 1])->get();
       
       $properties     =  PropertyMaster::select('property_master.id', 'property_master.name_en', 'property_master_list.value_en', 'property_master_list.value_ar')->leftJoin('property_master_list', 'property_master_list.master_id', '=', 'property_master.id')->where(['status' => 1, 'property_master.property_type' => 'yacht'])->orderBy('sort_order', 'desc')->get();
        $city = DB::table('city')->select('id', 'city_name_en')->where(["status" => 1, "country_id" => $yacht->country_id])->get();
        $vendors          = Users::where(['status'=>1,'user_type'=>'vendor'])->where('user_service_type','LIKE','%3%')->get();
        return view('admin.yacht.form', compact(
            'city',
            'vendors',
            'yacht_makes',
            'vehicle_year',
           'country',
            'body_conditions',
            'properties',
            'page_title',
            'yacht'
        
        ));
    }

    public function save(Request $request)
    {

        $yacht = Yacht::find($request->id);
        if ($yacht == null) {
            $yacht = new Yacht;
        }
        $yacht->title_en          = $request->title_en;
        $yacht->title_ar          = $request->title_ar;
        $yacht->user_id          = $request->user_id;
        $yacht->description_eng          = $request->description_eng;
        $yacht->desciption_arb          = $request->desciption_arb;
        $yacht->price          = $request->price;
        $yacht->offer_price          = $request->offer_price;
        $yacht->actual_price      = ($request->offer_price>0)?$request->offer_price:$request->price;
        $yacht->city_id          = $request->city_id;
        $yacht->country_id          = $request->country_id;
        $yacht->warranty          = $request->warranty;
        $yacht->body_condition_id          = $request->body_condition_id;
        $yacht->length          = $request->length;
        $yacht->length_unit          = $request->length_unit;
        $yacht->year_of_model          = $request->year_of_model;
        $yacht->make_id          = $request->make_id;
        $yacht->seller_type          = $request->seller_type;
        $yacht->status          = $request->status == 1 ? 1 : 0;
        $yacht->save();

        if (!empty($request->yacht_features)) {
            $ins = [];
            foreach ($request->yacht_features as $key => $row) {
                $ins[$key]['car_id'] = $yacht->id;
                $ins[$key]['feature_id'] = $row;
            }
            if (!empty($ins)) {
                DB::table('yacht_features_list')->where(['car_id' => $yacht->id])->delete();
                DB::table('yacht_features_list')->insert($ins);
            }
        }
        if (!empty($request->extra_features)) {
            $ins = [];

            foreach ($request->extra_features as $key => $row) {
                $ins[$key]['yacht_id'] = $yacht->id;
                $ins[$key]['extras_id'] = $row;
            }
            if (!empty($ins)) {
                DB::table('car_extras')->where(['yacht_id' => $yacht->id])->delete();
                DB::table('car_extras')->insert($ins);
            }
        }

        if (!empty($request->master_id)) {
            $ins = [];
            $key1 = 0;
            foreach ($request->master_id as $key => $row) {
                if (!empty($request->value_en[$key]) || !empty($request->value_ar[$key])) {
                    $ins[$key1]['property_id'] = $yacht->id;
                    $ins[$key1]['property_type'] = 'yacht';
                    $ins[$key1]['master_id'] = $row;
                    $ins[$key1]['value_en'] = $request->value_en[$key];
                    $ins[$key1]['value_ar'] = $request->value_ar[$key];
                    $key1++;
                }
            }
            if (!empty($ins)) {
                DB::table('property_master_list')->where(['property_id' => $yacht->id])->delete();
                DB::table('property_master_list')->insert($ins);
            }
        }
        return response()->json(['success' => true, 'message' => 'Record has been saved successfully']);
    }

    public function Images(Request $request)
    {
        // dd($request);
        $images = PropertyImage::orderBy('sort_order', 'ASC')->where(["property_id" => $request->id, 'property_type' => 'yacht'])->distinct()->get();
        // dd($images);
        $imageArr = [];
        if ($images) {
            foreach ($images as $image) {
                $tempArray = [];
                $tempArray['property_id'] = $image->property_id;
                $tempArray['property_images_id'] = $image->property_images_id;
                $tempArray['property_images_name'] = $image->property_images_name;
                $tempArray['property_images_path'] = $image->property_images_name;
                $tempArray['sort_order'] = $image->sort_order;
                $tempArray['file_type'] = $image->file_type;
                $tempArray['property_type'] = 'yacht';
                array_push($imageArr, $tempArray);
            }
            return response()->json(['success' => true, 'images' => $imageArr, 'message' => "Images loaded successfully"]);
        }

        return response()->json(['success' => true, 'images' => $imageArr, 'message' => "Images not found"]);
    }

    public function DeleteImage(Request $request)
    {
        // dd($request);
        $record = PropertyImage::where("property_images_id", $request->id);
        if ($record) {
            $record->delete();
            return response()->json(['success' => true, 'message' => "Image has been delete successfully"]);
        }
        return response()->json(['success' => false, 'message' => "Something went wrong."]);
    }

    public function imageOrderChange(Request $request)
    {
        // dd($request);

        foreach ($request->image_sort_order as $id => $val) {
            $record = PropertyImage::where("property_images_id", $id)->first();
            // dd($record);
            if ($record) {
                $record->sort_order = $val;
                $record->save();
            }
        }
        return response()->json(['success' => true, 'message' => "Order changed successfully"]);
    }

      public function ImageUpload(Request $request)
    {

        // $imageName = time().'.'.$request->image->extension();  
        // $imageName = $request->image->move('/uploads/property/images', $imageName);
        // dd($imageName);
        // $extension = $request->image->extension();
        // $response = image_upload($request, 'yacht', 'image');
        // if ($response['status']) {
        //     $imageName = $response['link'];
        //     $record = new PropertyImage;
        //     $record->property_id = $request->yacht_id;
        //     $record->sort_order = $request->image_sort_order;
        //     $record->file_type = $extension;
        //     $record->property_images_name = $imageName;
        //     $record->property_type = 'yacht';
        //     $record->save();
        // }

        if($request->hasfile('image'))
        {
           $response = image_bulk_upload($request,'yacht','image');
           $i=0;
           foreach($response as $row)
           {
               if($row['status']){
                   $imageName = $row['link'];
                   $record = new PropertyImage;
                   $record->property_id = $request->yacht_id;
                   $record->sort_order = $request->image_sort_order+$i;
                   $record->file_type = 'jpg';
                   $record->property_images_name = $imageName;
                   $record->property_type = 'yacht';
                   $record->save();
                   $i++;
               } 
           }
        }

        


        return redirect()->route("admin.yachts");
    }
    function getModelByMake(Request $request)
    {
        $record = ModelType::select('model_id', 'title')->where(["model_language_code" => 1, "model_status" => 1, "make_id" => $request->make])->get();
        return response()->json(['status' => 1, 'data' => $record]);
    }
    function getCities(Request $request)
    {
        $record = DB::table('city')->select('id', 'city_name_en')->where(["status" => 1, "country_id" => $request->country_id])->get();
        return response()->json(['status' => 1, 'data' => $record]);
    }
}
