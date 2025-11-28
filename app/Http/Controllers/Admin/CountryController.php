<?php

namespace App\Http\Controllers\Admin;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;
use App\Models\Country;

class CountryController extends Controller
{
    public function index(Request $request)
    {
        $countries = Country::orderBy('country_name', 'asc')->get();
        return view('admin.country.index', compact('countries'));
    }

    public function create(Request $request)
    {
        $page_title = "Add New country";
        $country = new country();
        return view('admin.country.form', compact('page_title', 'country'));
    }
    public function edit(Request $request, $id)
    {
        $page_title = "Update country";
        $country = Country::where("country_id", $id)->first();
        return view('admin.country.form', compact('page_title', 'country'));
    }

    public function save(Request $request)
    {

        if ($request->id != null) {
            $country = Country::find($request->id);
        } else {
            $country = new country();
        }
        $country->country_status     = $request->country_status == 1 ? 1 : 0;
        $country->country_dial_code     = $request->country_dial_code;
        $country->country_name = $request->country_name;
        $country->country_name_ar = $request->country_name_ar;
        $country->timezone = $request->timezone;
    //    $country->currency_name = $request->currency_name;
      //  $country->iso_name = $request->iso_name;

        $country->save();
        return redirect()->route('admin.country')->with('message', 'Record has been saved successfully');
    }

    public function delete(Request $request)
    {
        $record = Country::find($request->id);
        if ($record) {
            $record->delete();
            return response()->json(['success' => true, 'message' => "Record has been delete successfully"]);
        }
        return response()->json(['success' => false, 'message' => "Something went wrong."]);
    }
}
