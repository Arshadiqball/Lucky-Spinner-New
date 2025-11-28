<?php

namespace App\Http\Controllers\Admin;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;
use App\Models\Horsepower;

class HorsepowerController extends Controller
{
    public function index(Request $request)
    {
        $horsepowers = Horsepower::orderBy('sort_order', 'desc')->get();
        return view('admin.horsepower.index', compact('horsepowers'));
    }

    public function create(Request $request)
    {
        $page_title = "Add New horsepower";
        $horsepower = new Horsepower();
        return view('admin.horsepower.form', compact('page_title', 'horsepower'));
    }
    public function edit(Request $request, $id)
    {
        $page_title = "Update Body condition";
        $horsepower = Horsepower::where("id", $id)->first();
        return view('admin.horsepower.form', compact('page_title', 'horsepower'));
    }

    public function save(Request $request)
    {

        if ($request->id != null) {
            $horsepower = Horsepower::find($request->id);
        } else {
            $horsepower = new Horsepower();
        }
        $horsepower->status     = $request->status == 1 ? 1 : 0;
        $horsepower->sort_order     = $request->sort_order;
        $horsepower->name_en = $request->name_en;
        $horsepower->name_ar = $request->name_ar;

        $horsepower->save();
        return redirect()->route('admin.horsepower')->with('message', 'Record has been saved successfully');
    }

    public function delete(Request $request)
    {
        $record = Horsepower::find($request->id);
        if ($record) {
            $record->delete();
            return response()->json(['success' => true, 'message' => "Record has been delete successfully"]);
        }
        return response()->json(['success' => false, 'message' => "Something went wrong."]);
    }
}
