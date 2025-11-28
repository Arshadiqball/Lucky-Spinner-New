<?php

namespace App\Http\Controllers\Admin;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;
use App\Models\BodyCondition;

class BodyConditionController extends Controller
{
    public function index(Request $request)
    {
        $body_conditions = BodyCondition::orderBy('sort_order', 'desc')->get();
        return view('admin.body_condition.index', compact('body_conditions'));
    }

    public function create(Request $request)
    {
        $page_title = "Add New body_condition";
        $body_condition = new BodyCondition();
        return view('admin.body_condition.form', compact('page_title', 'body_condition'));
    }
    public function edit(Request $request, $id)
    {
        $page_title = "Update Body condition";
        $body_condition = BodyCondition::where("id", $id)->first();
        return view('admin.body_condition.form', compact('page_title', 'body_condition'));
    }

    public function save(Request $request)
    {

        if ($request->id != null) {
            $body_condition = BodyCondition::find($request->id);
        } else {
            $body_condition = new BodyCondition();
        }
        $body_condition->status     = $request->status == 1 ? 1 : 0;
        $body_condition->sort_order     = $request->sort_order;
        $body_condition->name_en = $request->name_en;
        $body_condition->vehicle_type = $request->vehicle_type;
        $body_condition->name_ar = $request->name_ar;

        $body_condition->save();
        return redirect()->route('admin.body_condition')->with('message', 'Record has been saved successfully');
    }

    public function delete(Request $request)
    {
        $record = BodyCondition::find($request->id);
        if ($record) {
            $record->delete();
            return response()->json(['success' => true, 'message' => "Record has been delete successfully"]);
        }
        return response()->json(['success' => false, 'message' => "Something went wrong."]);
    }
}
