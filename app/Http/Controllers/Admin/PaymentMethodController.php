<?php

namespace App\Http\Controllers\Admin;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Facades\Hash;
use App\Models\PaymentMethods;

class PaymentMethodController extends Controller
{
    public function index(Request $request)
    {
        
        $page_heading  = "Payment Methods";
        $data = PaymentMethods::where('status','!=',5)->orderBy('id','desc')->get();
        return view('admin.payments.index', compact('page_heading','data'));
    }
    public function create($id=null)
    {	
    	$page_heading  = "Create Payment Method";
    	$payment = null;
    	if($id !=null) {
    		$payment = PaymentMethods::find($id);
    		$page_heading  = "Edit Payment Method";
    	}
    	return view('admin.payments.form', compact('page_heading','payment'));
    }
    public function save(Request $request)
    {	
    	
    	if ($request->id != null) {
            $PaymentMethods = PaymentMethods::find($request->id);            
          
        } else {
            $PaymentMethods = new PaymentMethods();
        }
        $PaymentMethods->name 	=	 $request->name;
    	if ($request->file("image")) {
            $response = image_save($request->file("image"), config('global.payment_image_upload_dir'));
            if ($response['status']) {
                $PaymentMethods->image     = $response['link'];
            }
        }
        $PaymentMethods->status 	=	 $request->status;
        $PaymentMethods->ios 		=	 (int)$request->ios;
        $PaymentMethods->android 	=	 (int)$request->android;
        if($PaymentMethods->save() ) {
        	$status = "1";
        	$message = "Payment method saved successfully";
        } else {
        	$status = "0";
        	$message = "Failed";
        }
        return response()->json(['success' => $status, 'message' => $message]);

    }

    public function delete(Request $request)
    {
        $record = PaymentMethods::find($request->id);
        if ($record) {             
            $record->status  = 5;
            $record->save();  
            return response()->json(['success' => true, 'message' => "Record has been deleted successfully"]);
        }
        return response()->json(['success' => false, 'message' => "Something went wrong."]);
    }
    
}