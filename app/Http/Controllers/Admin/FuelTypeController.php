<?php

namespace App\Http\Controllers\Admin;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;
use App\Models\FuelType;

class FuelTypeController extends Controller
{
    public function index(Request $request)
    {
        $fuel_types = FuelType::orderBy('sort_order', 'desc')->get();
        return view('admin.fuel_type.index', compact('fuel_types'));
    }

    public function create(Request $request)
    {
        $page_title = "Add New fuel_type";
        $fuel_type = new FuelType();
        return view('admin.fuel_type.form', compact('page_title', 'fuel_type'));
    }
    public function edit(Request $request, $id)
    {
        $page_title = "Update Body condition";
        $fuel_type = FuelType::where("id", $id)->first();
        return view('admin.fuel_type.form', compact('page_title', 'fuel_type'));
    }

    public function save(Request $request)
    {

        if ($request->id != null) {
            $fuel_type = FuelType::find($request->id);
        } else {
            $fuel_type = new FuelType();
        }
        $fuel_type->status     = $request->status == 1 ? 1 : 0;
        $fuel_type->sort_order     = $request->sort_order;
        $fuel_type->name_en = $request->name_en;
        $fuel_type->name_ar = $request->name_ar;

        $fuel_type->save();
        return redirect()->route('admin.fuel_type')->with('message', 'Record has been saved successfully');
    }

    public function delete(Request $request)
    {
        $record = FuelType::find($request->id);
        if ($record) {
            $record->delete();
            return response()->json(['success' => true, 'message' => "Record has been delete successfully"]);
        }
        return response()->json(['success' => false, 'message' => "Something went wrong."]);
    }
}
