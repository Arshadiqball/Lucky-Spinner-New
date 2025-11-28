<?php

namespace App\Http\Controllers\Admin;

use App\Http\Controllers\Controller;
use App\Models\Amenity;
use App\Models\Article;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;
use App\Models\Property;
use App\Models\VehicleType;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Facades\Hash;
use App\Models\AdminUser;
use App\Models\YoutubeVideo;
use App\Models\PropertyImage;

use App\Models\Category;
use App\Models\PropertyType;
use App\Models\Area;
use App\Models\Users;

class PropertyController extends Controller
{
    
    public function index(Request $request){

        $data["property"] = Property::orderBy('property_id','DESC')->distinct()->get();
        // if($request->area_id){
        //     $data["property"] = Property::with('area')->where('area_id',$request->area_id)->orderBy('property_id','desc')->get();
        // }dd($data);
        return view('admin.property.property_list', compact('data'));
    }

    public function create(Request $request){
        
        $categories     =  Category::where('status', 1)->orderBy('sort_order','desc')->get();
        $property_types = PropertyType::where('status', 1)->orderBy('sort_order','desc')->get();
        $amenities      = Amenity::where('status',1)->get();
        $areas          = Area::where('status',1)->get();
        $vendors          = Users::where(['status'=>1,'user_type'=>'vendor'])->where('user_service_type','LIKE','%1%')->get();
        $country  = DB::table('country')->where(['country_status' => 1])->get();   
        $page_title = "Add New Property";
        $property = new Property;
        $city=[];
        
        return view('admin.property.property_add_edit', compact('city','country','vendors','categories','property_types','amenities','property','page_title','areas'));
    }
    public function edit(Request $request, $id){

        $categories     =  Category::where('status', 1)->orderBy('sort_order','desc')->get();
        $property_types = PropertyType::where('status', 1)->orderBy('sort_order','desc')->get();
        $amenities      = Amenity::where('status',1)->get();
        $areas          = Area::where('status',1)->get();
        $vendors          = Users::where(['status'=>1,'user_type'=>'vendor'])->where('user_service_type','LIKE','%1%')->get();
        $country  = DB::table('country')->where(['country_status' => 1])->get();
        $page_title = "Update New Property";
        $property = Property::with('category','propertytype')->where("property_id", $id)->first();
        $city = DB::table('city')->select('id', 'city_name_en')->where(["status" => 1, "country_id" => $property->country_id])->get();
        return view('admin.property.property_add_edit', compact('city','country','vendors','categories','property_types','amenities','property','page_title','areas'));
    }

    public function saveProperty(Request $request){
        // dd($request->all());
        if($request->id == null){
            $property = new Property;            
            $property->property_status = 1;            
            $property->property_created_date = date("Y-m-d H:i:s");
            $message = "Property saved successfully";
        } else {
            $property = Property::find($request->id);
            $property->property_status = $request->status ? 1 : 0;            
            $message = "Property saved successfully";
        }
        $lat = "";
        $long = ""; 
        if($request->location){
            $location = explode(",",$request->location);
            $lat = $location[0];
            $long = $location[1]; 
        }

        $property->area_id            = $request->area_id;
        $property->user_id            = $request->user_id;
        $property->property_type            = $request->property_type;
        $property->property_name            = $request->property_name;
        $property->property_name_ar         = $request->property_name_ar;
        $property->property_bedroom         = $request->property_bedroom;
        $property->property_bathroom        = $request->property_bathroom;
        $property->property_sqft            = $request->property_sqft;
        $property->property_desc            = $request->property_desc;
        $property->property_desc_ar         = $request->property_desc_ar;
        $property->property_amenities       = $request->amenities ? implode(',',$request->amenities) : "";
        $property->property_location        = ($request->txt_location) ? $request->txt_location : '';
        $property->property_language_code   = 1;
        $property->latitude                 = $lat;
        $property->longitude                = $long;
        $property->category_type            = $request->category_type;
        $property->bedroom_maids            = $request->bedroom_maids ? 1 : 0;
        $property->is_premium               = $request->is_premium ? 1 : 0;
        $property->is_sale                  = $request->is_sale ? 1 : 0;
        $property->service_charges          = $request->service_charges;
        $property->completion_level         = $request->completion_level;
        $property->featured                 = $request->featured ? 1 : 0;
        $property->rent_type                = $request->category_type == 2 ? $request->rent_type : "";
        $property->property_price           = $request->property_price;
        $property->offer_price              = $request->offer_price;
        $property->discount_percentage      = $request->discount_percentage;
        $property->city_id      = $request->city_id;
        $property->country_id      = $request->country_id;
        $property->actual_price      = ($request->offer_price>0)?$request->offer_price:$request->property_price;

        $property->vacational_rent          =   $request->vacational_rent ? 1 : 0;
        $property->short_term_rent          =   $request->short_term_rent ? 1 : 0;
        $property->recomended               =   $request->recomended ? 1 : 0;
        $property->luxary_house             =   $request->luxary_house ? 1 : 0;
        $property->allow_guest             =   $request->allow_guest ? 1 : 0;

        $property->start_date         = date('Y-m-d ',strtotime($request->start_date)) ;
        $property->end_date           = date('Y-m-d ',strtotime($request->end_date));
       $property->save();
       
        if(!empty($request->amenities)){
        DB::table('property_amenities')->where('property_id',$property->id)->delete();
        foreach($request->amenities as $key=> $row){
            $data[$key]['property_id']=$property->property_id;
            $data[$key]['amenities_id']=$row;
        }
            DB::table('property_amenities')->insert($data);
        }
        

        return response()->json(['success' => true, 'message' => $message]);
    }

    public function deleteProperty(Request $request){
        $record = Property::find($request->id);
        if($record){
            $record->delete();
            return response()->json(['success' => true, 'message' => "Record has been delete successfully"]);
        } 
        return response()->json(['success' => false, 'message' => "Something went wrong."]);
    }

    public function properImages(Request $request){
        // dd($request);
        $images = PropertyImage::orderBy('sort_order','ASC')->where("property_id", $request->id)->distinct()->get();
        // dd($images);
        $imageArr = [];
        if($images){            
            foreach($images as $image){
                $tempArray = [];
                $tempArray['property_id'] = $image->property_id;
                $tempArray['property_images_id'] = $image->property_images_id;
                $tempArray['property_images_name'] = $image->property_images_name;
                $tempArray['property_images_path'] = $image->property_images_name;
                $tempArray['sort_order'] = $image->sort_order;
                $tempArray['file_type'] = $image->file_type;
                array_push($imageArr, $tempArray);

            }
            return response()->json(['success' => true, 'images' => $imageArr, 'message' => "Images loaded successfully"]);
        }
        
        return response()->json(['success' => true, 'images' => $imageArr, 'message' => "Images not found"]);
    }

    public function properDeleteImage(Request $request){
        // dd($request);
        $record = PropertyImage::where("property_images_id", $request->id);
        if($record){
            $record->delete();
            return response()->json(['success' => true, 'message' => "Image has been delete successfully"]);
        } 
        return response()->json(['success' => false, 'message' => "Something went wrong."]);
    }

    public function imageOrderChange(Request $request){
        // dd($request);

        foreach($request->image_sort_order as $id => $val){
            $record = PropertyImage::where("property_images_id", $id)->first();
            // dd($record);
            if($record){
                $record->sort_order = $val;
                $record->save();
            }
        }
        return response()->json(['success' => true, 'message' => "Order changed successfully"]);
    }

      public function propertyImageUpload(Request $request){

          if($request->hasfile('image'))
         {
            $response = image_bulk_upload($request,'property','image');
            $i=0;
            foreach($response as $row)
            {
                if($row['status']){
                    $imageName = $row['link'];
                    $record = new PropertyImage;
                    $record->property_id = $request->property_id;
                    $record->sort_order = $request->image_sort_order+$i;
                    $record->file_type = 'jpg';
                    $record->property_images_name = $imageName;
                    $record->save();
                    $i++;
                } 
            }
         }
         
        // $extension = $request->image->extension();
        // $response = image_upload($request,'property','image');
        // if($response['status']){
        //     $imageName = $response['link'];
        //     $record = new PropertyImage;
        //     $record->property_id = $request->property_id;
        //     $record->sort_order = $request->image_sort_order;
        //     $record->file_type = $extension;
        //     $record->property_images_name = $imageName;
        //     $record->save();
        // }


        return redirect()->route("admin.property.list");
    }
}
