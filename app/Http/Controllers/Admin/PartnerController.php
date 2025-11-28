<?php

namespace App\Http\Controllers\admin;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;
use App\Models\Partner;
use Validator;

class PartnerController extends Controller
{
    /**
     * Display a listing of the resource.
     *
     * @return \Illuminate\Http\Response
     */
    public function index()
    {
        $page_title = "Built On";
        $data  = Partner::orderBy('id', 'Desc')->get();
        return view('admin.partner.index', compact('page_title', 'data'));
    }

    /**
     * Show the form for creating a new resource.
     *
     * @return \Illuminate\Http\Response
     */
    public function create()
    {
        $page_title = "Create Built On";
        $partner = new Partner();

        return view('admin.partner.form', compact('page_title', 'partner'));
    }

    /**
     * Show the form for editing the specified resource.
     *
     * @param  int  $id
     * @return \Illuminate\Http\Response
     */
    public function edit($id)
    {
        $partner = Partner::find($id);
        $page_title = "Edit Built On";
        return view('admin.partner.form', compact('page_title', 'partner'));
    }

    /**
     * Store a newly created resource in storage.
     *
     * @param  \Illuminate\Http\Request  $request
     * @return \Illuminate\Http\Response
     */
    public function save(Request $request)
    {
        if ($request->id != null) {
            $request->validate([
                'name' => 'required',
                //'image' => 'required|image|max:2048',
                'status' => 'required'
            ]);
            $partner = Partner::find($request->id);
        } else {
            $request->validate([
                'name' => 'required',
                'image' => 'required|image|max:2048',
                'status' => 'required'
            ]);
            $partner = new Partner();
        }


        $partner->name = $request->name;
        $partner->status = $request->status;

        if ($request->file("image")) {
            $response = image_upload($request, 'partner', 'image');
            if ($response['status']) {
                $partner->image     = $response['link'];
            }
        }
        $partner->save();
        return redirect()->route('admin.partner')->with('message', 'Record has been saved successfully');
    }

    /**
     * Display the specified resource.
     *
     * @param  int  $id
     * @return \Illuminate\Http\Response
     */
    public function show($id)
    {
        //
    }


    /**
     * Update the specified resource in storage.
     *
     * @param  \Illuminate\Http\Request  $request
     * @param  int  $id
     * @return \Illuminate\Http\Response
     */
    public function update(Request $request, $id)
    {

        $request->validate([
            'name' => 'required',
            //  'image' => 'required|image|max:2048',
            'status' => 'required'
        ]);





        $partner = Partner::find($id);
        $data = array(
            'name' => $request->name,
            'status' => $request->status
        );
        if ($request->file("image")) {
            $response = image_upload($request, 'partner', 'image');
            if ($response['status']) {
                $data['image'] = $response['link'];
            }
        }

        if ($partner->update($data)) :
            return redirect()->route('admin.partner')->with('success',  'Record has been saved successfully');
        else :
            return redirect()->route('admin.partner')->with('error', ' Partner details not updated');
        endif;
    }

    /**
     * Remove the specified resource from storage.
     *
     * @param  int  $id
     * @return \Illuminate\Http\Response
     */

    public function delete(Request $request)
    {
        $record = Partner::find($request->id);
        if ($record) {
            $record->delete();
            return response()->json(['success' => true, 'message' => "Record has been delete successfully"]);
        }
        return response()->json(['success' => false, 'message' => "Something went wrong."]);
    }
}
