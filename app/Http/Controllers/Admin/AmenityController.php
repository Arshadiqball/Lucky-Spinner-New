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
use App\Models\YoutubeVideo;
use App\Models\PropertyImage;

class AmenityController extends Controller
{

    public function index(Request $request){
        $amenities = Amenity::orderBy('amenities_id','desc')->get();
        return view('admin.amenity.index', compact('amenities'));
    }

    public function create(Request $request){
        $page_title = "Add New Amenity";
        $amenity = new Amenity();
        $amenity->status = 1;
        return view('admin.amenity.form', compact('page_title','amenity'));
    }

    public function edit(Request $request, $id){
        $page_title = "Update Amenity";
        $amenity = Amenity::where("amenities_id", $id)->first();;
        return view('admin.amenity.form', compact('page_title','amenity'));
    }

    public function save(Request $request){

        $amenity = Amenity::where("amenities_id", $request->id)->first();
        if($amenity == null){
            $amenity = new Amenity;
        }

        $amenity->amenities_name      = $request->amenities_name;
        $amenity->status              = $request->status == 1 ? 1 : 0;
        $amenity->created_date        = date("Y-m-d H:i:s");
        $amenity->save();
        $message = "Amenity saved successfully";

        return response()->json(['success' => true, 'message' => $message]);
    }
}
