<?php

namespace App\Http\Controllers\Admin;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;
use App\Models\Color;

class ColorController extends Controller
{
    public function index(Request $request)
    {
        $colors = Color::orderBy('sort_order', 'desc')->get();
        return view('admin.color.index', compact('colors'));
    }

    public function create(Request $request)
    {
        $page_title = "Add New color";
        $color = new Color();
        return view('admin.color.form', compact('page_title', 'color'));
    }
    public function edit(Request $request, $id)
    {
        $page_title = "Update Body condition";
        $color = Color::where("id", $id)->first();
        return view('admin.color.form', compact('page_title', 'color'));
    }

    public function save(Request $request)
    {

        if ($request->id != null) {
            $color = Color::find($request->id);
        } else {
            $color = new Color();
        }
        $color->status     = $request->status == 1 ? 1 : 0;
        $color->sort_order     = $request->sort_order;
        $color->name_en = $request->name_en;
        $color->vehicle_type = $request->vehicle_type;
        $color->name_ar = $request->name_ar;

        $color->save();
        return redirect()->route('admin.color')->with('message', 'Record has been saved successfully');
    }

    public function delete(Request $request)
    {
        $record = Color::find($request->id);
        if ($record) {
            $record->delete();
            return response()->json(['success' => true, 'message' => "Record has been delete successfully"]);
        }
        return response()->json(['success' => false, 'message' => "Something went wrong."]);
    }
}
