<?php

namespace App\Http\Controllers\Admin;

use App\Http\Controllers\Controller;
use App\Models\Amenity;
use App\Models\Article;
use Illuminate\Http\Request;
use DB;
use App\Models\Property;
use App\Models\VehicleCategory;
use App\Models\Car;
use App\Models\Users;
use Auth;
use Hash;
use App\Models\AdminUser;
use App\Models\YoutubeVideo;
use App\Models\PropertyImage;
use App\Models\CarExtras;
use App\Models\CarFeatures;
use App\Models\PropertyMaster;
use App\Models\Brands;
use App\Models\ModelType;

class CarsController extends Controller
{

    public function index(Request $request)
    {
        $cars = Car::with('category')->orderBy('id', 'desc')->get();
        return view('admin.car.index', compact('cars'));
    }

    public function create(Request $request)
    {
        $page_title = "Add New Car";
        $car = new Car();
        $car->status = 1;
        $car->extra_features = [];
        $car->car_features = [];
        $car_makes     = Brands::where(['vehicle_type_id' => 1])->orderBy('name_en', 'asc')->get();
        $car_specs  = DB::table('car_specs')->where(['status' => 1])->get();
        $vehicle_year  = DB::table('vehicle_year')->where('status', 1)->get();
        $color  = DB::table('color')->where(['status' => 1])->get();
        $transmission_type  = DB::table('transmission_type')->where(['transmission_language_code' => 1, 'transmission_status' => 1])->get();
        $country  = DB::table('country')->where(['country_status' => 1])->get();
        $body_conditions  = DB::table('body_conditions')->where(['status' => 1])->get();
        $mechanical_condition  = DB::table('mechanical_condition')->where(['status' => 1])->get();
        $hoursepower  = DB::table('hoursepower')->get();
        $doors_list           = ['2' => '2 door', '3' => '3 door', '4' => '4 door', '5' => '5+ door'];
        $cylinder_list      =   DB::table('cylinders')->where(['status' => 1])->get();//['3' => '3', '4' => '4', '5' => '5', '6' => '6', '8' => '8', '10' => '10', '12' => '12'];
        $seater_list         = ['2' => '2 Seats', '4' => '4 Seats', '5' => '5 Seats', '6' => '6 Seats','7' => '7 Seats', '8' => '8 Seats', '10' => '10 Seats', '11' => '10+ Seats'];
        $fuel_type  = DB::table('fuel_type')->where(['status' => 1])->get();
        $car_categories =  VehicleCategory::where('status', 1)->orderBy('sort_order', 'desc')->get();
        $car_features     =  CarFeatures::where('status', 1)->orderBy('sort_order', 'desc')->get();
        $extra_features     =  CarExtras::where('status', 1)->orderBy('sort_order', 'desc')->get();
        $properties    =  PropertyMaster::where(['status' => 1, 'property_type' => 'car'])->orderBy('sort_order', 'desc')->get();
        $model = $city = [];
        $vendors          = Users::where(['status'=>1,'user_type'=>'vendor'])->where('user_service_type','LIKE','%2%')->get();
        return view('admin.car.form', compact(
            'car_makes',
            'vendors',
            'car_specs',
            'vehicle_year',
            'color',
            'transmission_type',
            'country',
            'body_conditions',
            'mechanical_condition',
            'hoursepower',
            'doors_list',
            'cylinder_list',
            'seater_list',
            'fuel_type',
            'properties',
            'page_title',
            'car',
            'car_categories',
            'extra_features',
            'car_features',
            'model',
            'city'
        ));
    }

    public function edit(Request $request, $id)
    {
        $page_title = "Update Car";
        $car = Car::find($id);
        $car_makes     = Brands::where(['vehicle_type_id' => 1])->orderBy('name_en', 'asc')->get();
        $car_specs  = DB::table('car_specs')->where(['status' => 1])->get();
        $vehicle_year  = DB::table('vehicle_year')->where('status', 1)->get();
        $color  = DB::table('color')->where(['status' => 1])->get();
        $transmission_type  = DB::table('transmission_type')->where(['transmission_language_code' => 1, 'transmission_status' => 1])->get();
        $country  = DB::table('country')->where(['country_status' => 1])->get();
        $body_conditions  = DB::table('body_conditions')->where(['status' => 1])->get();
        $mechanical_condition  = DB::table('mechanical_condition')->where(['status' => 1])->get();
        $hoursepower  = DB::table('hoursepower')->get();
        $doors_list           = ['2' => '2 door', '3' => '3 door', '4' => '4 door', '5' => '5+ door'];
        $cylinder_list      = DB::table('cylinders')->where(['status' => 1])->get(); // ['3' => '3', '4' => '4', '5' => '5', '6' => '6', '8' => '8', '10' => '10', '12' => '12'];
        $seater_list         = ['2' => '2 Seats', '4' => '4 Seats', '5' => '5 Seats', '6' => '6 Seats', '8' => '8 Seats', '10' => '10 Seats', '11' => '10+ Seats'];
        $fuel_type  = DB::table('fuel_type')->where(['status' => 1])->get();

        $car->extra_features = DB::table('car_extras')->where(['car_id' => $id])->pluck('extras_id')->toArray();
        $car->car_features =   DB::table('car_features_list')->where(['car_id' => $id])->pluck('feature_id')->toArray();
        $car_features     =    CarFeatures::where('status', 1)->orderBy('sort_order', 'desc')->get();
        $extra_features     =  CarExtras::where('status', 1)->orderBy('sort_order', 'desc')->get();
        $car_categories     =  VehicleCategory::where('status', 1)->orderBy('sort_order', 'desc')->get();
        $properties     =  PropertyMaster::select('property_master.id', 'property_master.name_en', 'property_master_list.value_en', 'property_master_list.value_ar')->leftJoin('property_master_list', 'property_master_list.master_id', '=', 'property_master.id')->where(['status' => 1, 'property_master.property_type' => 'car'])->orderBy('sort_order', 'desc')->get();
        $city = DB::table('city')->select('id', 'city_name_en')->where(["status" => 1, "country_id" => $car->country_id])->get();
        $model = ModelType::select('model_id', 'title')->where(["model_status" => 1, "make_id" => $car->make_id])->get();
        $vendors          = Users::where(['status'=>1,'user_type'=>'vendor'])->where('user_service_type','LIKE','%2%')->get();
        return view('admin.car.form', compact(
            'model',
            'city',
            'vendors',
            'car_makes',
            'car_specs',
            'vehicle_year',
            'color',
            'transmission_type',
            'country',
            'body_conditions',
            'mechanical_condition',
            'hoursepower',
            'doors_list',
            'cylinder_list',
            'seater_list',
            'fuel_type',
            'properties',
            'page_title',
            'car',
            'car_categories',
            'extra_features',
            'car_features'
        ));
    }

    public function save(Request $request)
    {

        $car = Car::find($request->id);
        if ($car == null) {
            $car = new Car;
        }
        $car->title_en          = $request->title_en;
        $car->title_ar          = $request->title_ar;
        $car->user_id          =$request->user_id;
        $car->vehicle_category          = $request->vehicle_category;
        $car->description_eng          = $request->description_eng;
        $car->desciption_arb          = $request->desciption_arb;
        $car->price          = $request->price;
        $car->offer_price          = $request->offer_price;
        $car->actual_price      = ($request->offer_price>0)?$request->offer_price:$request->price;
        $car->city_id          = $request->city_id;
        $car->country_id          = $request->country_id;
        $car->color_id          = $request->color_id;
        $car->warranty          = $request->warranty;
        $car->kilometer          = $request->kilometer;
        $car->mechanical_condition_id          = $request->mechanical_condition_id;
        $car->body_condition_id          = $request->body_condition_id;
        $car->car_spec          = $request->car_spec;
        $car->doors          = $request->doors;
        $car->seater          = $request->seater;
        $car->cylinders          = $request->cylinders;
        $car->hoursepower          = $request->hoursepower;
        $car->transmission_id          = $request->transmission_id;
        $car->fuel_type_id          = $request->fuel_type_id;
        $car->mileage_unit          = $request->mileage_unit;
        $car->car_type          = $request->car_type;
        $car->fuel_economy          = $request->fuel_economy;
        $car->car_type          = $request->car_type;
        $car->year_of_model          = $request->year_of_model;
        $car->vehicle_category          = $request->vehicle_category;
        $car->model_id          = $request->model_id;
        $car->make_id          = $request->make_id;

        $car->status          = $request->status == 1 ? 1 : 0;
        $car->save();

        if (!empty($request->car_features)) {
            $ins = [];
            foreach ($request->car_features as $key => $row) {
                $ins[$key]['car_id'] = $car->id;
                $ins[$key]['feature_id'] = $row;
            }
            if (!empty($ins)) {
                DB::table('car_features_list')->where(['car_id' => $car->id])->delete();
                DB::table('car_features_list')->insert($ins);
            }
        }
        if (!empty($request->extra_features)) {
            $ins = [];

            foreach ($request->extra_features as $key => $row) {
                $ins[$key]['car_id'] = $car->id;
                $ins[$key]['extras_id'] = $row;
            }
            if (!empty($ins)) {
                DB::table('car_extras')->where(['car_id' => $car->id])->delete();
                DB::table('car_extras')->insert($ins);
            }
        }

        if (!empty($request->master_id)) {
            $ins = [];
            $key1 = 0;
            foreach ($request->master_id as $key => $row) {
                if (!empty($request->value_en[$key]) || !empty($request->value_ar[$key])) {
                    $ins[$key1]['property_id'] = $car->id;
                    $ins[$key1]['property_type'] = 'car';
                    $ins[$key1]['master_id'] = $row;
                    $ins[$key1]['value_en'] = $request->value_en[$key];
                    $ins[$key1]['value_ar'] = $request->value_ar[$key];
                    $key1++;
                }
            }
            if (!empty($ins)) {
                DB::table('property_master_list')->where(['property_id' => $car->id])->delete();
                DB::table('property_master_list')->insert($ins);
            }
        }
        return response()->json(['success' => true, 'message' => 'Record has been saved successfully']);
    }

    public function Images(Request $request)
    {
        // dd($request);
        $images = PropertyImage::orderBy('sort_order', 'ASC')->where(["property_id" => $request->id, 'property_type' => 'car'])->distinct()->get();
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
                $tempArray['property_type'] = 'car';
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
        if ($request->hasfile('image')) {
            $response = image_bulk_upload($request, 'car', 'image');
            $i = 0;
            foreach ($response as $row) {
                if ($row['status']) {
                    $imageName = $row['link'];
                    $record = new PropertyImage;
                    $record->property_id = $request->car_id;
                    $record->sort_order = $request->image_sort_order + $i;
                    $record->file_type = 'jpg';
                    $record->property_images_name = $imageName;
                    $record->property_type = 'car';
                    $record->save();
                    $i++;
                }
            }
        }
        // $extension = $request->image->extension();
        // $response = image_upload($request, 'car', 'image');
        // if ($response['status']) {
        //     $imageName = $response['link'];
        //     $record = new PropertyImage;
        //     $record->property_id = $request->car_id;
        //     $record->sort_order = $request->image_sort_order;
        //     $record->file_type = $extension;
        //     $record->property_images_name = $imageName;
        //     $record->property_type = 'car';
        //     $record->save();
        // }


        return redirect()->route("admin.cars");
    }
    function getModelByMake(Request $request)
    {
        $record = ModelType::select('model_id', 'title')->where(["model_status" => 1, "make_id" => $request->make])->get();
        return response()->json(['status' => 1, 'data' => $record]);
    }
    function getCities(Request $request)
    {
        $record = DB::table('city')->select('id', 'city_name_en')->where(["status" => 1, "country_id" => $request->country_id])->get();
        return response()->json(['status' => 1, 'data' => $record]);
    }
}
