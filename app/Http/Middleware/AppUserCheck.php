<?php

namespace App\Http\Middleware;
use App;
use Closure;
use App\Models\Users;
use Validator;
use Illuminate\Support\Facades\Config;

class AppUserCheck
{
    /**
     * Handle an incoming request.
     *
     * @param  \Illuminate\Http\Request  $request
     * @param  \Closure  $next
     * @return mixed
     */
    public function handle($request, Closure $next)
    {
        $status  = "0";
        $message = "";
        $o_data  = [];
        $errors  = [];

        $validator = Validator::make($request->all(),[
            'access_token'      => 'required'
        ]);

        if ($validator->fails()) {
            $status = "0";
            $message = "Session Expired.Please login";
            $errors = $validator->messages();
            return response()->json(['status'=>$status,'message'=>$message,'errors'=>(object)$errors,'oData'=>(object)$o_data],401);
        }
        else
        {
            $lang = App::getLocale();
            $access_token  = $request->access_token;
            $current_user  = Users::where(['access_token'=>($access_token)])->first();
            if(isset($request->user_timezone)) {
                Config::set('global.date_timezone',$request->user_timezone);
            }
            if( empty($current_user))
            {
                $message = __('language.session_expired');
                $message ='Session Expired.Please login';
                return response()->json(['status'=>$status,'message'=>$message,'errors'=>(object)$errors,'oData'=>(object)$o_data],401);
            }
            date_default_timezone_set(config('global.date_timezone'));
            $request->request->add(['current_user' => $current_user,'user_id'=>$current_user['id']]);
            return $next($request);
        }
    }
}
