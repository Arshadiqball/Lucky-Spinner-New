<?php

namespace App\Http\Controllers\admin;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;
use App\Models\Faq;

class FaqController extends Controller
{
    /**
     * Display a listing of the resource.
     *
     * @return \Illuminate\Http\Response
     */
    public function index()
    {
        $page_title = "FAQ's";
        $data  = Faq::orderBy('id', 'Desc')->get();
        return view('admin.faq.index',compact('page_title','data'));
    }

    /**
     * Show the form for creating a new resource.
     *
     * @return \Illuminate\Http\Response
     */
    public function create()
    {
        $page_title = "Create FAQ";
        $faq= new Faq();

        return view('admin.faq.form',compact('page_title','faq'));
    }

    /**
     * Show the form for editing the specified resource.
     *
     * @param  int  $id
     * @return \Illuminate\Http\Response
     */
    public function edit($id)
    {
        $faq=Faq::find($id);
        $page_title = "Edit Faq / " .$faq->title_en;
        return view('admin.faq.form',compact('page_title','faq'));
    }

    /**
     * Store a newly created resource in storage.
     *
     * @param  \Illuminate\Http\Request  $request
     * @return \Illuminate\Http\Response
     */
    public function store(Request $request)
    {
        $request->validate([
            'title_en' => 'required',
            //'title_ar' => 'required',
            'desc_en' => 'required',
           // 'desc_ar' => 'required'
        ]);
        $data = array(
            'title_en' => $request->title_en,
           // 'title_ar' => $request->title_ar,
            'desc_en' => $request->desc_en,
           // 'desc_ar' => $request->desc_ar
        );
        $save=Faq::create($data);
        if($save):
            return redirect()->route('admin.faq.index')->with('success',  'Record has been saved successfully');
        else:
            return redirect()->route('admin.faq.index')->with('error',' FAQ not created');
        endif;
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
            'title_en' => 'required',
           // 'title_ar' => 'required',
            'desc_en' => 'required',
           // 'desc_ar' => 'required'
        ]);
        $faq=Faq::find($id);
        $data = array(
            'title_en' => $request->title_en,
            //'title_ar' => $request->title_ar,
            'desc_en' => $request->desc_en,
           // 'desc_ar' => $request->desc_ar
        );

        if($faq->update($data)):
            return redirect()->route('admin.faq.index')->with('success',  'Record has been saved successfully');
        else:
            return redirect()->route('admin.faq.index')->with('error',' FAQ not updated');
        endif;
    }

    /**
     * Remove the specified resource from storage.
     *
     * @param  int  $id
     * @return \Illuminate\Http\Response
     */
    public function destroy($id)
    {
        $faq = Faq::findOrFail($id);
    
        if ($faq->delete()) {
            return redirect()->route('admin.faq.index')->with('success', 'Record deleted successfully');
        }
    
        return redirect()->route('admin.faq.index')->with('error', 'Failed to delete record');
    }

}
