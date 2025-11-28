<?php

namespace App\Http\Controllers\Admin;

use App\Http\Controllers\Controller;
use App\Models\Amenity;
use App\Models\Article;
use Illuminate\Http\Request;
use DB;
use App\Models\Watch;
use App\Models\Users;
use App\Models\PropertyImage;
use App\Models\PropertyMaster;
use App\Models\Brands;

class WatchController extends Controller
{

    public function index(Request $request)
    {
        $watch = Watch::orderBy('id', 'desc')->get();
        return view('admin.watch.index', compact('watch'));
    }

    public function create(Request $request)
    {
        $page_title = "Add New Watch";
        $watch = new Watch();
        $watch->status = 1;
        $brands     = Brands::where(['vehicle_type_id' => 3])->orderBy('name_en', 'asc')->get();
        $color  = DB::table('color')->where(['status' => 1])->get();
        $vendors          = Users::where(['status'=>1,'user_type'=>'vendor'])->where('user_service_type','LIKE','%3%')->get();
        $properties    =  PropertyMaster::where(['status' => 1, 'property_type' => 'watch'])->orderBy('sort_order', 'desc')->get();
        $hour_marker    =  DB::table('hour_marker')->where(['status' => 1])->orderBy('name_en', 'asc')->get();
        $watch_styles    =  DB::table('watch_styles')->where(['status' => 1])->orderBy('name_en', 'asc')->get();
        $gender    =  [['id'=>1,'name'=>'Men'],['id'=>2,'name'=>'Women'],['id'=>3,'name'=>'Unisex']];
        return view('admin.watch.form', compact('vendors','brands','color','properties', 'page_title', 'watch','gender','watch_styles','hour_marker' ));
    }

    public function edit(Request $request, $id)
    {
        $page_title = "Update Watch";
        $watch = Watch::find($id);
        $brands     = Brands::where(['vehicle_type_id' => 3])->orderBy('name_en', 'asc')->get();
        $color  = DB::table('color')->where(['status' => 1])->get();
        $hour_marker    =  DB::table('hour_marker')->where(['status' => 1])->orderBy('name_en', 'asc')->get();
        $watch_styles    =  DB::table('watch_styles')->where(['status' => 1])->orderBy('name_en', 'asc')->get();
        $gender    =  [['id'=>1,'name'=>'Men'],['id'=>2,'name'=>'Women'],['id'=>3,'name'=>'Unisex']];
        $vendors          = Users::where(['status'=>1,'user_type'=>'vendor'])->where('user_service_type','LIKE','%3%')->get();
        $properties     =  PropertyMaster::select('property_master.id', 'property_master.name_en', 'property_master_list.value_en', 'property_master_list.value_ar')->leftJoin('property_master_list', 'property_master_list.master_id', '=', 'property_master.id')->where(['status' => 1, 'property_master.property_type' => 'watch'])->orderBy('sort_order', 'desc')->get();
        return view('admin.watch.form', compact('vendors','brands','color','properties', 'page_title', 'watch','gender','watch_styles','hour_marker'));
    }

    public function save(Request $request)
    {

        $watch = Watch::find($request->id);
        if ($watch == null) {
            $watch = new Watch;
        }
        $watch->title_en          = $request->title_en;
        $watch->title_ar          = $request->title_ar;
        $watch->user_id          = $request->user_id;
       // $watch->vehicle_category          = $request->vehicle_category;
        $watch->description_eng          = $request->description_eng;
        $watch->desciption_arb          = $request->desciption_arb;
        $watch->price          = $request->price;
        $watch->offer_price          = $request->offer_price;
        $watch->actual_price      = ($request->offer_price>0)?$request->offer_price:$request->price;
        $watch->display_type          = $request->display_type;
        $watch->brand_id          = $request->brand_id;
        $watch->warranty          = $request->warranty;
        $watch->color_id          = $request->color_id;
        $watch->style_id          = $request->style_id;
        $watch->gender          = $request->gender;
        $watch->box          = $request->box;
        $watch->papers          = $request->papers;
        $watch->case_size          = $request->case_size;
        $watch->hour_marker          = $request->hour_marker;
        $watch->water_resistance          = $request->water_resistance;
        $watch->status          = $request->status == 1 ? 1 : 0;
        $watch->save();

       
        
        if (!empty($request->master_id)) {
            $ins = [];
            $key1 = 0;
            foreach ($request->master_id as $key => $row) {
                if (!empty($request->value_en[$key]) || !empty($request->value_ar[$key])) {
                    $ins[$key1]['property_id'] = $watch->id;
                    $ins[$key1]['property_type'] = 'watch';
                    $ins[$key1]['master_id'] = $row;
                    $ins[$key1]['value_en'] = $request->value_en[$key];
                    $ins[$key1]['value_ar'] = $request->value_ar[$key];
                    $key1++;
                }
            }
            if (!empty($ins)) {
                DB::table('property_master_list')->where(['property_id' => $watch->id])->delete();
                DB::table('property_master_list')->insert($ins);
            }
        }
        return response()->json(['success' => true, 'message' => 'Record has been saved successfully']);

    }

    public function Images(Request $request)
    {
        // dd($request);
        $images = PropertyImage::orderBy('sort_order', 'ASC')->where(["property_id" => $request->id, 'property_type' => 'watch'])->distinct()->get();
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
                $tempArray['property_type'] = 'watch';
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
        // $response = image_upload($request, 'watch', 'image');
        // if ($response['status']) {
        //     $imageName = $response['link'];
        //     $record = new PropertyImage;
        //     $record->property_id = $request->watch_id;
        //     $record->sort_order = $request->image_sort_order;
        //     $record->file_type = $extension;
        //     $record->property_images_name = $imageName;
        //     $record->property_type = 'watch';
        //     $record->save();
        // }

        if($request->hasfile('image'))
        {
           $response = image_bulk_upload($request,'watch','image');
           $i=0;
           foreach($response as $row)
           {
               if($row['status']){
                   $imageName = $row['link'];
                   $record = new PropertyImage;
                   $record->property_id = $request->watch_id;
                   $record->sort_order = $request->image_sort_order+$i;
                   $record->file_type = 'jpg';
                   $record->property_images_name = $imageName;
                   $record->property_type = 'watch';
                   $record->save();
                   $i++;
               } 
           }
        }


        return redirect()->route("admin.watches");
    }
}
