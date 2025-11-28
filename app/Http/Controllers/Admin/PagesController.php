<?php

namespace App\Http\Controllers\Admin;

use App\Http\Controllers\Controller;
use App\Models\Amenity;
use App\Models\Article;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;
use App\Models\Property;
use App\Models\VehicleCategory;
use App\Models\VehicleType;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Facades\Hash;
use App\Models\AdminUser;
use App\Models\YoutubeVideo;
use App\Models\ContactUsQueries;
use App\Models\ContactUsSetting;


class PagesController extends Controller
{
    public function contact_quries()
    {
        $page_heading = "Contact Us Queries";
        $queries  = ContactUsQueries::orderBy('id', 'Desc')->get();
        return view('admin.contact.index',compact('page_heading','queries'));
    }


    public function contact_details()
    {
        $page_heading = "Contact Us Details";
        $page  = ContactUsSetting::first();
        if($page == null){
            $page  = new ContactUsSetting();
        }
        return view('admin.contact.contact_settings',compact('page_heading','page'));
    }
    public function contact_us_setting_store(Request $request)
    {
        $contact = ContactUsSetting::first();
        
        if($contact == null){
            $contact  = new ContactUsSetting();
            $message = 'Contact us setting has been Created.';
        }
        $contact->title_en  =  $request->title_en;
        $contact->title_ar  =  $request->title_ar;
        $contact->email  =  $request->email;
        $contact->mobile  =  $request->mobile;
        $contact->desc_en  =  $request->desc_en;
        $contact->desc_ar  =  $request->desc_ar;
        $contact->location  =  $request->location;
        $contact->latitude  =  $request->latitude;
        $contact->longitude  =  $request->longitude;
      $contact->linkedin  =  $request->linkedin;
        $contact->twitter  =  $request->twitter;
        $contact->youtube  =  $request->youtube;
        $contact->facebook  =  $request->facebook;
        $contact->instagram  =  $request->instagram;
        $contact->twitch  =  $request->twitch;
        $contact->tiktok  =  $request->tiktok;
        $contact->snabchat  =  $request->snabchat;
        $contact->round_duration = $request->round_duration;

        if ($contact->save()){
            $message = 'Contact us setting has been updated.';
            return redirect()->back()->with('success',  $message);
        }
        
        return redirect()->back()->with('error', 'Unable to update Contact us setting');
    }

    public function index(Request $request){
        $cms_pages = Article::get();
        return view('admin.cms_pages.index', compact('cms_pages'));
    }

    public function create(Request $request){
        $page_title = "Add New Page";
        $cms_page = new Article();
        $cms_page->status = 1;
        $articleType = \App\Models\Articletype::where('article_type_status',1)->get();
        return view('admin.cms_pages.form', compact('page_title','cms_page','articleType'));
    }
    public function edit(Request $request, $id){
        $page_title = "Update Page";
        $cms_page = Article::where("id", $id)->first();
        $articleType = \App\Models\Articletype::where('article_type_status',1)->get();
        return view('admin.cms_pages.form', compact('page_title','cms_page','articleType'));
    }

    public function save(Request $request){
        
        if($request->id != null){
            $cms_page = Article::find($request->id);
        }else{
            $cms_page = new Article();
        }
        $cms_page->status     = $request->status == 1 ? 1 : 0;
        $cms_page->title_en     = $request->title_en;
      //  $cms_page->title_ar     = $request->title_ar;
        $cms_page->desc_en = $request->desc_en;
       // $cms_page->desc_ar = $request->desc_ar;
        $cms_page->article_type_id = $request->article_type_id;
        $cms_page->save();
        return redirect()->route('admin.cms_pages')->with('message', 'Record has been saved successfully');
    }

    public function delete(Request $request){
        $record = Article::find($request->id);
        if($record){
            $record->delete();
            return response()->json(['success' => true, 'message' => "Record has been delete successfully"]);
        } 
        return response()->json(['success' => false, 'message' => "Something went wrong."]);
    }


}
