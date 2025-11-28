<?php

namespace App\Http\Controllers\Admin;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;
use App\Models\Cylinder;

class CylinderController extends Controller
{
    public function index(Request $request)
    {
        $cylinders = Cylinder::orderBy('sort_order', 'desc')->get();
        return view('admin.cylinder.index', compact('cylinders'));
    }

    public function create(Request $request)
    {
        $page_title = "Add New cylinder";
        $cylinder = new Cylinder();
        return view('admin.cylinder.form', compact('page_title', 'cylinder'));
    }
    public function edit(Request $request, $id)
    {
        $page_title = "Update cylinder";
        $cylinder = Cylinder::where("id", $id)->first();
        return view('admin.cylinder.form', compact('page_title', 'cylinder'));
    }

    public function save(Request $request)
    {

        if ($request->id != null) {
            $cylinder = Cylinder::find($request->id);
        } else {
            $cylinder = new Cylinder();
        }
        $cylinder->status     = $request->status == 1 ? 1 : 0;
        $cylinder->sort_order     = $request->sort_order;
        $cylinder->name_en = $request->name_en;
        $cylinder->name_ar = $request->name_ar;

        $cylinder->save();
        return redirect()->route('admin.cylinder')->with('message', 'Record has been saved successfully');
    }

    public function delete(Request $request)
    {
        $record = Cylinder::find($request->id);
        if ($record) {
            $record->delete();
            return response()->json(['success' => true, 'message' => "Record has been delete successfully"]);
        }
        return response()->json(['success' => false, 'message' => "Something went wrong."]);
    }
}
