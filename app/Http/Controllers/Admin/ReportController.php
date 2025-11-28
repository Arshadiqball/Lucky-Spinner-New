<?php

namespace App\Http\Controllers\admin;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;

use App\Models\SubscriptionPackages;
use App\Models\Transaction;
use App\Models\CustomerBooking;
use App\Models\Property;
use App\Models\Users;

class ReportController extends Controller
{
    public function customers_report(Request $request){
        $customers = Users::where("user_type",'user')->orWhereNull("user_type")->with('countryname')->withSum('payments', 'redeem_amount')->get();
        
        return view('admin.reports.customers_report', compact('customers'));
    }
    
    public function pending_payments(){
        
        $pending_payment = "pending_payment";
        $customers = Users::where("user_type",'user')->orWhereNull("user_type")->inRandomOrder()->limit(5)->get();
        return view('admin.reports.customers_report', compact('customers', 'pending_payment'));
    }

    public function payments_report(Request $request){
       
        $paymentMthods =  \App\Models\PaymentMethods::where('status',1)->orderBy('id','desc')->get();
        $payments = \App\Models\PaymentReport::with('user')->orderBy('id','desc')->select('payment_report.*','users.name')->join('users','users.id','payment_report.user_id');
        if(isset($request->payment_gateway) && $request->payment_gateway!=null) {
            $payments = $payments ->where('payment_gateway',$request->payment_gateway);
        }
        if(isset($request->payment_status) && $request->payment_status!='999') {
            $payments = $payments ->where('redeem_status',$request->payment_status);
        } 
        if(isset($request->payment_date) && $request->payment_date!=null) {
            $payments = $payments ->whereDate('payment_report.created_at','>=',date('Y-m-d',strtotime($request->payment_date) ));
        }
        if(isset($request->end_date) && $request->end_date!=null) {
            $payments = $payments ->whereDate('payment_report.created_at','<=',date('Y-m-d',strtotime($request->end_date) ));
        }
        $payments = $payments ->get();
        return view('admin.reports.payments_report', compact('payments','paymentMthods'));
    }

    public function top_searched_properties(Request $request){
        $properties = Property::withCount('search_history','rating_reviews')->orderBy('property_id','desc')->get();
        return view('admin.reports.top_searched_properties', compact('properties'));
    }


    public function top_properties(Request $request){
        $properties = Property::withCount('customer_bookings','rating_reviews')->orderBy('property_id','desc')->get();
        return view('admin.reports.top_properties', compact('properties'));
    }

    public function top_services(Request $request){
        $services = Property::withCount('customer_bookings','rating_reviews')->orderBy('property_id','desc')->get();
        return view('admin.reports.top_services', compact('services'));
    }

    public function sales_report(Request $request){
        $customer_bookings  = CustomerBooking::with('user','property','watch','yacht','car')->orderBy('id', 'Desc')->get();
        return view('admin.reports.sales_report', compact('customer_bookings'));
    }

    public function sales_history(Request $request){
        $customer_bookings  = CustomerBooking::with('user','property','car','watch','yacht')->orderBy('id', 'Desc')->get();
        return view('admin.reports.sales_history', compact('customer_bookings'));
    }

    public function redeemed(Request $request) 
    {
        $payObj = \App\Models\PaymentReport::find($request->id);
        $payObj->redeem_status = 1;
        $payObj->paid_date = gmdate('Y-m-d H:i:s');
        $payObj->save();       
        return response()->json(['success' => true, 'message' => "Updated successfully"]);
    }

    public function contest_report(Request $request){
       
       $page_heading = 'Contest Report';
       $companies = \App\Models\Company::where('deleted',0)->where('active',1)->get();
        $contest = \App\Models\Contest::orderBy('id','desc')->withCount(['rounds', 'joinedpeople','winners'])->with(['company','country','winners.user' => function ($q) {
                $q->withSum('payments', 'redeem_amount'); // Sum payments for each user
            }]); // print_r( $list);
        if(isset($request->contest_status) && $request->contest_status !='999') {
            if($request->contest_status ==3) {
                $contest = $contest ->where('contest_time','>',date('Y-m-d H:i:s'));
            } else if($request->contest_status ==0) {
                $contest = $contest ->where('contest_time','<',date('Y-m-d H:i:s'))->where('contest_status',$request->contest_status);
            } else {
                $contest = $contest ->where('contest_status',$request->contest_status);
            }
        }
        if(isset($request->company_id) && $request->company_id !='') {
          $contest = $contest ->where('company_id',$request->company_id);
        }
        if(isset($request->start_date) && $request->start_date !='') {
          $contest = $contest ->where('start_date','>=',date('Y-m-d',strtotime($request->start_date)));
        }
        if(isset($request->end_date) && $request->end_date !='') {
          $contest = $contest ->where('start_date','<=',date('Y-m-d',strtotime($request->end_date)));
        }
        $list = $contest->get();
       
        
        
        return view('admin.reports.contest_report', compact('list','page_heading','companies'));
    }

    public function winners(Request $request){
        
        $page_heading = "Winners Report";
        $list = \App\Models\ContestWinner::with('contest','user.countryname')->orderBy('id','desc');
        if(isset($request->start_date) && $request->start_date !='') {
          $list = $list ->whereDate('created_at','>=',date('Y-m-d',strtotime($request->start_date)));
        }
        if(isset($request->end_date) && $request->end_date !='') {
          $list = $list ->whereDate('created_at','<=',date('Y-m-d',strtotime($request->end_date)));
        }
        $list = $list ->get();
        return view('admin.reports.winners', compact('page_heading','list'));
    }

    public function contestInvoice($id)
    {
        $page_heading = 'Report Details';
        $contest  = \App\Models\Contest::with(['company','rounds'=>function($q){
            $q->orderBy('round_id','asc');
        },'winners','country'])->withCount(['joinedpeople','rounds'])->find($id); 
        
      return view('admin.reports.invoice', compact('page_heading','contest'));   
    }
    
}
