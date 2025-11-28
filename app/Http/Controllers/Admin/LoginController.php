<?php

namespace App\Http\Controllers\Admin;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;

class LoginController extends Controller
{
    public function login(){
        return view('admin.login');
    }

    public function save(Request $request){
       
        $request->validate([
            'email' => ['required', 'email'],
            'password' => 'required',
        ]);
        
        // Validate request
        if (Auth::attempt(['email' => $request->email, 'password' => $request->password,'user_type'=>'admin'])) { 
            if($request->timezone){
                $request->session()->put('user_timezone',$request->timezone);
            }  
            return response()->json(['success' => true, 'message' => "Logged in seccussfully."]);
        }
       

        // return false response if credentials are not valid
        return response()->json(['success' => false, 'message' => "Invalid Credentials!"]);
    }
}
