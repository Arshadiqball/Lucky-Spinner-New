<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use App\Models\Subscription;
use Illuminate\Support\Facades\Validator;

class HomeController extends Controller
{
    /**
     * Create a new controller instance.
     *
     * @return void
     */
    public function __construct()
    {
        // $this->middleware('auth');
    }

    /**
     * Show the application dashboard.
     *
     * @return \Illuminate\Contracts\Support\Renderable
     */
    public function index()
    {
        return view('frontend.index');
    }
    public function subscibe(Request $request)
    {
        $validator  = Validator::make($request->all(), [
            'email' => ['required', 'string', 'email', 'max:255', 'unique:subscribe_email'],
        ],['email.unique'=>'You are already subscribed.']);
        if ($validator->fails()) {
            if($request->ajax){
                return response()->json(['status' => 0, 'message' => $validator->messages()->first()]); 
            }
            return redirect()->back()->with('error',$validator->messages()->first());
        }
        $subscribe = new Subscription();
        $subscribe->email = $request->email;
        if($subscribe->save()){
            if($request->ajax){
                return response()->json(['status' => 1, 'message' => 'Subscription completed Successfully.']); 
            }
            return redirect()->back()->with('message','Subscription completed Successfully.');
        }
        if($request->ajax){
            return response()->json(['status' => 0, 'message' => 'Unable to Subscribe.']); 
        }
        return redirect()->back()->with('error','Unable to Subscribe.');
    }
}
