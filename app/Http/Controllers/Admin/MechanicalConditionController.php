<?php

namespace App\Http\Controllers\Admin;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;
use App\Models\MechanicalCondition;

class MechanicalConditionController extends Controller
{
    public function index(Request $request)
    {
        $mechanical_conditions = MechanicalCondition::orderBy('sort_order', 'desc')->get();
        return view('admin.mechanical_condition.index', compact('mechanical_conditions'));
    }

    public function create(Request $request)
    {
        $page_title = "Add New mechanical_condition";
        $mechanical_condition = new MechanicalCondition();
        return view('admin.mechanical_condition.form', compact('page_title', 'mechanical_condition'));
    }
    public function edit(Request $request, $id)
    {
        $page_title = "Update Body condition";
        $mechanical_condition = MechanicalCondition::where("id", $id)->first();
        return view('admin.mechanical_condition.form', compact('page_title', 'mechanical_condition'));
    }

    public function save(Request $request)
    {

        if ($request->id != null) {
            $mechanical_condition = MechanicalCondition::find($request->id);
        } else {
            $mechanical_condition = new MechanicalCondition();
        }
        $mechanical_condition->status     = $request->status == 1 ? 1 : 0;
        $mechanical_condition->sort_order     = $request->sort_order;
        $mechanical_condition->name_en = $request->name_en;
        $mechanical_condition->name_ar = $request->name_ar;

        $mechanical_condition->save();
        return redirect()->route('admin.mechanical_condition')->with('message', 'Record has been saved successfully');
    }

    public function delete(Request $request)
    {
        $record = MechanicalCondition::find($request->id);
        if ($record) {
            $record->delete();
            return response()->json(['success' => true, 'message' => "Record has been delete successfully"]);
        }
        return response()->json(['success' => false, 'message' => "Something went wrong."]);
    }
}
