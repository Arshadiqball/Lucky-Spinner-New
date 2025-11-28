<?php

namespace App\Http\Controllers\Admin;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Facades\Hash;
use App\Models\GetPoints;
use FFMpeg;
use FFMpeg\Coordinate\TimeCode;
use FFMpeg\Coordinate\Dimension;
use Validator;

class PointsController extends Controller
{
    public function index(Request $request)
    {
    	$points =   GetPoints::orderBy('id','desc')->get(); 
        return view('admin.points.index', compact('points'));
    }

    public function delete(Request $request)
    {
        $record = GetPoints::find($request->id);
        if ($record) {
            
            $record->delete();
            return response()->json(['success' => true, 'message' => "Record has been delete successfully"]);
        }
        return response()->json(['success' => false, 'message' => "Something went wrong."]);
    }
    public function create(Request $request)
    {
    	$points = null;
    	$page_title = "Get Points Setup";
        if($request->id) {
           $points = GetPoints::find($request->id);
        }
    	return view('admin.points.create', compact('points','page_title'));
    }
    public function save(Request $request)
    {
        $status  = "0";
        $validator = Validator::make($request->all(), [
           'name' => 'required|max:255',
           'video_file' => '', // 25 max video length in second
           
        ],['name.required'=>'name is required',
        'video_file.video'=>'Must be video file with 10 seconds duration'
        ]);
        if ($validator->fails()) {
          $status = "0";
          $message = "Validation error occured";
          $errors = $validator->messages();
          return response()->json(['success' => false, 'message' => $message,'errors'=>$errors]);
        } else {
            if ($request->id != null) {           
                $point = GetPoints::find($request->id);
            } else {
                $point = new GetPoints();
            }
            if ($request->file("video_file")) {
                $response = image_save($request->file("video_file"), config('global.contest_image_upload_dir'));
                if ($response['status']) {
                    $point->video_file     = $response['link'];               
                    $file = $request->file('video_file');
                    $filename = $file->getClientOriginalName();
                    $point->duration_in_seconds = getDurationSeconds(get_uploaded_image_url($response['link'],'contest_image_upload_dir'));
                    // getDurationSeconds(get_uploaded_image_url($response['link'],'contest_image_upload_dir'));
                   
                }
            }
            if($request->video_url !=null ) {
                $point->duration_in_seconds = getYoutubeVideoDuration($request->video_url); 
                $point->video_url   = $request->video_url;
                $point->video_file  = '';
            } else {
                $point->video_url   = '';
            }
            $point->video_type = $request->video_type;
            $point->name        = $request->name;
            
            $point->point       = $request->point;
            $point->status       = $request->status; //  print_r($point);
            if($point->save() ) {
                $message = "Data saved successfully";
                $status = "1";
            }
            return response()->json(['success' => $status, 'message' => $message]);
        }
    }
}