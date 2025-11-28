<?php

namespace App\Http\Controllers\Admin;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;
use App\Models\CarSpec;

class CarSpecController extends Controller
{
    public function index(Request $request)
    {
        $car_specs = CarSpec::orderBy('sort_order', 'desc')->get();
        return view('admin.car_spec.index', compact('car_specs'));
    }

    public function create(Request $request)
    {
        $page_title = "Add New Car Specification";
        $car_spec = new CarSpec();
        return view('admin.car_spec.form', compact('page_title', 'car_spec'));
    }
    public function edit(Request $request, $id)
    {
        $page_title = "Update Car Specification";
        $car_spec = CarSpec::where("id", $id)->first();
        return view('admin.car_spec.form', compact('page_title', 'car_spec'));
    }

    public function save(Request $request)
    {

        if ($request->id != null) {
            $car_spec = CarSpec::find($request->id);
        } else {
            $car_spec = new CarSpec();
        }
        $car_spec->status     = $request->status == 1 ? 1 : 0;
        $car_spec->sort_order     = $request->sort_order;
        $car_spec->name_en = $request->name_en;
        $car_spec->name_ar = $request->name_ar;

        $car_spec->save();
        return redirect()->route('admin.car_spec')->with('message', 'Record has been saved successfully');
    }

    public function delete(Request $request)
    {
        $record = CarSpec::find($request->id);
        if ($record) {
            $record->delete();
            return response()->json(['success' => true, 'message' => "Record has been delete successfully"]);
        }
        return response()->json(['success' => false, 'message' => "Something went wrong."]);
    }
}
