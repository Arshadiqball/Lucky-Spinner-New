<?php

namespace App\Http\Controllers\Admin;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Facades\Hash;
use App\Models\Policy;

class PoliciesController extends Controller
{
    public function index(Request $request){
        $policies = Policy::get();
        return view('admin.policies.index', compact('policies'));
    }

    public function create(Request $request){
        $page_title = "Add New Policy";
        $policy = new Policy();
        $policy->status = 1;
        return view('admin.policies.form', compact('page_title','policy'));
    }
    public function edit(Request $request, $id){
        $page_title = "Update Policy";
        $policy = Policy::where("id", $id)->first();
        return view('admin.policies.form', compact('page_title','policy'));
    }

    public function save(Request $request){
        
        if($request->id != null){
            $policy = Policy::find($request->id);
        }else{
            $policy = new Policy();
        }
        $policy->status     = $request->status == 1 ? 1 : 0;
        $policy->title_en     = $request->title_en;
        $policy->title_ar     = $request->title_ar;
        $policy->desc_en = $request->desc_en;
        $policy->desc_ar = $request->desc_ar;
        $policy->save();
        return redirect()->route('admin.policies')->with('message', 'Record has been saved successfully');
    }

    public function delete(Request $request){
        $record = Policy::find($request->id);
        if($record){
            $record->delete();
            return response()->json(['success' => true, 'message' => "Record has been delete successfully"]);
        } 
        return response()->json(['success' => false, 'message' => "Something went wrong."]);
    }

}
