<?php

namespace App\Http\Controllers\admin;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;
use App\Models\Banner;
use Validator;

class BannerController extends Controller
{
    /**
     * Display a listing of the resource.
     *
     * @return \Illuminate\Http\Response
     */
    public function index()
    {
        $page_title = "App Banner";
        $data  = Banner::orderBy('id', 'Desc')->get();
        return view('admin.banner.index', compact('page_title', 'data'));
    }

    /**
     * Show the form for creating a new resource.
     *
     * @return \Illuminate\Http\Response
     */
    public function create()
    {
        $page_title = "Create App Banner";
        $banner = new Banner();

        return view('admin.banner.form', compact('page_title', 'banner'));
    }

    /**
     * Show the form for editing the specified resource.
     *
     * @param  int  $id
     * @return \Illuminate\Http\Response
     */
    public function edit($id)
    {
        $banner = Banner::find($id);
        $page_title = "Edit App Banner";
        return view('admin.banner.form', compact('page_title', 'banner'));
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
            $banner = Banner::find($request->id);
        } else {
            $request->validate([
                'name' => 'required',
                'image' => 'required|image|max:2048',
                'status' => 'required'
            ]);
            $banner = new Banner();
        }


        $banner->name = $request->name;
        $banner->status = $request->status;

        if ($request->file("image")) {
            $response = image_upload($request, 'banner', 'image');
            if ($response['status']) {
                $banner->image     = $response['link'];
            }
        }
        $banner->save();
        return redirect()->route('admin.banner')->with('message', 'Record has been saved successfully');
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





        $banner = Banner::find($id);
        $data = array(
            'name' => $request->name,
            'status' => $request->status
        );
        if ($request->file("image")) {
            $response = image_upload($request, 'banner', 'image');
            if ($response['status']) {
                $data['image'] = $response['link'];
            }
        }

        if ($banner->update($data)) :
            return redirect()->route('admin.banner')->with('success',  'Record has been saved successfully');
        else :
            return redirect()->route('admin.banner')->with('error', ' Banner details not updated');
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
        $record = Banner::find($request->id);
        if ($record) {
            $record->delete();
            return response()->json(['success' => true, 'message' => "Record has been delete successfully"]);
        }
        return response()->json(['success' => false, 'message' => "Something went wrong."]);
    }
}
