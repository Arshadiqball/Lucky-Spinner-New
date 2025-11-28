<?php

namespace App\Http\Controllers\Admin;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;
use App\Models\VehicleCategory;
use App\Models\Models;
use App\Models\Brands;

class ModelsController extends Controller
{
    public function index(Request $request){
        
        $categories = Models::with('brands')->orderBy('model_id','desc')->get();
        return view('admin.models.index', compact('categories'));
    }

    public function create(Request $request){
        $page_title = "Add New Models";
        $models = new Models();
        $makes     = Brands::where(['status' => 1])->orderBy('name_en', 'asc')->get();
        return view('admin.models.form', compact('makes','page_title','models'));
    }
    public function edit(Request $request, $id){
        $page_title = "Update Models";
        $models = Models::where("model_id", $id)->first();
        $makes     = Brands::where(['status' => 1])->orderBy('name_en', 'asc')->get();
        return view('admin.models.form', compact('makes','page_title','models'));
    }

    public function save(Request $request){
        
        if($request->id != null){
            $models = Models::find($request->id);
        }else{
            $models = new Models();
        }
        $models->model_status     = $request->status == 1 ? 1 : 0;
        $models->title = $request->name_en;
        $models->title_ar = $request->name_ar;
        $models->make_id = $request->make_id;

        $models->save();
        return redirect()->route('admin.models')->with('message', 'Record has been saved successfully');
    }

    public function delete(Request $request){
        $record = Models::find($request->id);
        if($record){
            $record->delete();
            return response()->json(['success' => true, 'message' => "Record has been delete successfully"]);
        } 
        return response()->json(['success' => false, 'message' => "Something went wrong."]);
    }

}
