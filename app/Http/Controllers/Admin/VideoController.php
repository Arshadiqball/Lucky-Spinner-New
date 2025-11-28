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

class VideoController extends Controller
{
    public function index(Request $request){
        $videos = YoutubeVideo::distinct()->orderBy('video_id','DESC')->get();
        return view('admin.video.index', compact('videos'));
    }

    public function create(Request $request){
        $page_title = "Add New Video";
        $video = new YoutubeVideo();
        $video->status = 1;
        return view('admin.video.form', compact('video','page_title'));
    }
    public function edit(Request $request, $id){
        $page_title = "Update Video";
        $video = YoutubeVideo::where("video_id", $id)->first();
        return view('admin.video.form', compact('video','page_title'));
    }

    public function save(Request $request){
        $video = YoutubeVideo::where("video_id", $request->id)->first();
        if($video == null){
            $video = new YoutubeVideo;            
            $video->created_date = date("Y-m-d H:i:s");
        }
        $video->status = $request->status == 1 ? 1 : 0;            
        $video->youtube_video_link = $request->youtube_video_link;
        $video->youtube_video_id = $request->youtube_video_id;
        $video->save();
        $message = "Video saved successfully";
        return response()->json(['success' => true, 'message' => $message]);
    }

    public function delete(Request $request){
        $record = YoutubeVideo::find($request->id);
        if($record){
            $record->delete();
            return response()->json(['success' => true, 'message' => "Record has been delete successfully"]);
        } 
        return response()->json(['success' => false, 'message' => "Something went wrong."]);
    }

}
