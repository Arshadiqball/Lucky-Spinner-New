<?php

namespace App\Http\Controllers\Home;

use App\Http\Controllers\Controller;
use App\Models\HomeModel;
use App\Models\Property;
use App\Models\PropertyImage;
use App\Models\VehicleCategory;
use App\Models\VehicleType;
use App\Models\Amenity;
use DB;
use Illuminate\Http\Request;

class HomeController extends Controller
{
    public function index()
    {
        $premium = HomeModel::get_premium_properties(['is_premium' => 1, 'property_status' => 1])->take(10)->get();
        foreach ($premium as $key => $val) {
            $image = PropertyImage::where("property_id", $val->property_id)->orderBy('sort_order', 'asc')->first();
            $premium[$key]->image = isset($image->property_images_name) ? $image->property_images_name : '';
            $premium[$key]->image_count = PropertyImage::where("property_id", $val->property_id)->count();
        }
        $category_types =  VehicleType::where('vehicle_status', 1)->whereNotIn('vehicle_type_id', [1])->get();
        $property_types = VehicleCategory::orderBy('vehicle_category_id', 'DESC')->distinct()->get();
        return view('frontend.index', compact('premium','property_types','category_types'));
    }
    public function property_details($property_id)
    {
        if(!is_numeric($property_id)){
            $property_id = base64_decode($property_id);
        }
        $property = Property::select('property.*','vehicle_type_name')->join('vehicle_types','vehicle_types.vehicle_type_id','=','category_type')->where(["property_id"=>$property_id,'property_status'=>1])->first();
        if(!$property){
            abort(404);
        }
        $image = PropertyImage::where("property_id", $property_id)->orderBy('sort_order', 'asc')->first();
        $property_type = DB::table("vehicle_category")->where('vehicle_category_id',$property->property_type)->first();
        $property->property_type = isset($property_type->vehicle_category_name) ? $property_type->vehicle_category_name : '';
        $property->image = isset($image->property_images_name) ? $image->property_images_name : '';
        $images = PropertyImage::orderBy('sort_order','ASC')->where("property_id", $property_id)->distinct()->get();
        $am = explode(',',$property->property_amenities);
        $amenities_list = Amenity::where('status',1)->whereIn('amenities_id',$am)->get();
        return view('frontend.property_details', compact('property','images','amenities_list'));
    }
}
