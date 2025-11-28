<?php

namespace App\Http\Controllers\Admin;

use App\Http\Controllers\Controller;
use App\Models\Amenity;
use App\Models\Article;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;
use App\Models\Property;
use App\Models\VehicleType;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Facades\Hash;
use App\Models\AdminUser;
use App\Models\DiscountCoupon;
use App\Models\PropertyImage;

class DiscountCouponController extends Controller
{
    public function index(Request $request){
        $coupons = DiscountCoupon::orderBy('id','desc')->get();
        return view('admin.discount_coupons.index', compact('coupons'));
    }

    public function create(Request $request){
        $page_title = "Add New Coupon";
        $coupon = new DiscountCoupon();
        $coupon->status = 1;
        return view('admin.discount_coupons.form', compact('page_title','coupon'));
    }
    public function edit(Request $request, $id){
        $page_title = "Update Coupon";
        $coupon = DiscountCoupon::where("id", $id)->first();
        return view('admin.discount_coupons.form', compact('page_title','coupon'));
    }

    public function save(Request $request){
        // dd( $request->all());
        if($request->id != null){
            $coupon = DiscountCoupon::find($request->id);
        }else{
            $coupon = new DiscountCoupon();
        }
        $coupon_count = DiscountCoupon::whereNotIn('id',[$request->id])->where([['code', $request->code],['end_date' , '>=' , date('Y-m-d ',strtotime(date('Y-m-d')))]])->count();
        if($coupon_count > 0){
            return redirect()->back()->with('error', 'Coupon already exist.');
        }
        
        $coupon->code               = $request->code;
        $coupon->usage              = $request->usage;
        // $coupon->usage_per_user     = $request->usage_per_user;
        $coupon->discount           = $request->discount;
        $coupon->discount_type      = $request->discount_type == 'percentage' ? 'percentage' : 'amount';
        $coupon->status             = $request->status == 1 ? 1 : 0;
        $coupon->start_date         = date('Y-m-d ',strtotime($request->start_date)) ;
        $coupon->end_date           = date('Y-m-d ',strtotime($request->end_date));

        $coupon->save();
        return redirect()->route('admin.coupons')->with('message', 'Record has been saved successfully');
    }

    public function delete(Request $request){
        $record = DiscountCoupon::find($request->id);
        if($record){
            $record->delete();
            return response()->json(['success' => true, 'message' => "Record has been delete successfully"]);
        } 
        return response()->json(['success' => false, 'message' => "Something went wrong."]);
    }

}
