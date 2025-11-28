<?php

namespace App\Http\Controllers\Frontend;

use App\Http\Controllers\Controller;
use Illuminate\Support\Facades\Validator;
use Illuminate\Validation\Rule;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Facades\Hash;
use App\Models\AdminUser;
use App\Models\VendorStore;
use App\Models\Users;

use App\Models\CustomerBooking;
use App\Models\Country;
use App\Models\City;
use App\Models\Area;

class JobRequestController extends Controller
{
   
    public function index(Request $request){
        $user = Auth::user();
        $bookings = CustomerBooking::with('service','user')
                    ->whereHas('service.servicetype')
                    ->where('type','service')
                    ->where('service_provider_id',$user->id)
                    ->orderBy('id','desc')
                    ->paginate(6);

        $booking_count          = $bookings->count();
        return view('frontend.provider.job_request.index',compact('bookings','booking_count'));
    }
    public function view(Request $request,$id){
        $user       = Auth::user();
        $booking    = CustomerBooking::with('service.servicetype','user')
                        ->whereHas('service')
                        ->where('type','service')
                        ->where('service_provider_id',$user->id)
                        ->where('id',$id)
                        ->first();
        return view('frontend.provider.job_request.view',compact('booking'));
    }
     

}
