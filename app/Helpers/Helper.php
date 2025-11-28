<?php
use App\Models\PaymentMethods;
use PHPMailer\PHPMailer\PHPMailer;
use PHPMailer\PHPMailer\Exception;
require dirname(__DIR__,2) .'/phpmailer/src/PHPMailer.php';
require dirname(__DIR__,2) .'/phpmailer/src/Exception.php';
require dirname(__DIR__,2) .'/phpmailer/src/SMTP.php';

if (!function_exists('current_route')) {
    function current_route($routes)
    {
        return   in_array(\Route::currentRouteName(), $routes) ? true : false;
    }
}

if (!function_exists('active_routes')) {
    function active_routes($routes)
    {
        return  current_route($routes) == true ? 'show' : '';
    }
}
if (!function_exists('is_active')) {
    function is_active($route)
    {
        return  \Route::currentRouteName() ==  $route ? 'active' : '';
    }
}

if (!function_exists('contact_details')) {
    function contact_details()
    {
        return  \App\Models\ContactUsSetting::first();
    }
}
if (!function_exists('cms_pages')) {
    function cms_pages()
    {
        return  \App\Models\Article::where('status', 1)->get()->take(4);
    }
}
function sendSMS($to, $subject, $mailbody)
{
    return true;
}
if (!function_exists('ordinal')) {
    function ordinal($number) {
        if (!in_array(($number % 100), [11,12,13])) {
            switch ($number % 10) {
                case 1: return $number.'st';
                case 2: return $number.'nd';
                case 3: return $number.'rd';
            }
        }
        return $number.'th';
    }
}

function send_email($to, $subject, $mailbody)
{

    require base_path("vendor/autoload.php");
    $mail = new PHPMailer(true);
    try {
        $mail->SMTPDebug = 0;
        $mail->isSMTP(); 
        $mail->Host = config('app.MAIL_HOST');
        $mail->SMTPAuth = true;
        $mail->Username = config('app.MAIL_USERNAME');
        $mail->Password = config('app.MAIL_PASSWORD');
        $mail->SMTPSecure = config('app.MAIL_ENCRYPTION');
        $mail->Port = config('app.MAIL_PORT'); 
        $mail->setFrom(config('app.MAIL_FROM_ADDRESS'),config('app.MAIL_FROM_NAME'));
        $mail->addAddress($to);
        $mail->addCC('binshambrs@gmail.com');
        $mail->isHTML(true);
        $mail->Subject = $subject;
        $mail->Body    = $mailbody;
        $mail->SMTPOptions = array(
            'ssl' => array(
                'verify_peer' => false,
                'verify_peer_name' => false,
                'allow_self_signed' => true
            )
        );
        if (!$mail->send()) {
            return 0;
        } else {
            return 1;
        }
    } catch (Exception $e) {
        // dd($e->getMessage());
        return 0;
    }
}

function validate_upload_file_size($FILES)
{
    $status = 1;

    if (!empty($FILES['size'])) {
        $filesize = array_sum($FILES['size']);
        $size = round($filesize / 1024 / 1024, 1);
        $status = 0;
        if (!($size > config('global.maximum_file_upload_size'))) {
            $status = 1;
        }
    }

    return $status;
}
function amount_currency($amount)
{

    $amount = number_format($amount);
    return 'AED ' . $amount;
}
function amount_currency_type($amount, $type)
{
    if ($type == "single") {
        $type = "Hr";
    } else if ($type == "weekly") {
        $type = "Week";
    } else {
        $type = "Month";
    }
    $amount = number_format($amount);
    return 'AED ' . $amount . '/' . $type;
}
function dateformat($date)
{

    return date('d-m-Y', strtotime($date));
}

function check_null($value)
{
    return ($value) ? $value : '';
}

function areas($city_id = '')
{
    if ($city_id) {
        return  \App\Models\Area::where(['status' => 1, 'city_id' => $city_id])->get();
    }
    return  \App\Models\Area::where('status', 1)->get();
}
function cities()
{
    return  \App\Models\City::where(['status'=> 1,'city_language_code'=>1])->get();
}

function amount_double($amount){
  return  sprintf('%f', floatval($amount));
}
function winner_position($position){
  if($position==1){
      $str='First Prize';
  }else if($position==2){
      $str='Second Prize';
  }
  else if($position==3){
      $str='Third Prize';
  }else{
      $str=$position.' Prize'; 
  }
  return $str;
}
function  displaydate($date,$dateOnly= false)
{
    if($dateOnly) {
        return date('d M Y',strtotime($date));

    }
    return date('d M Y h:i A',strtotime($date));
}

function image_save($file,$model = 'category')
{
    if($file = $file){
    $dir = config('global.upload_path')."/".$model;
    $file_name = time().uniqid().".".$file->getClientOriginalExtension();
    $file->storeAs($dir,$file_name,config('global.upload_bucket'));
    return ['status' =>true,'link'=>$file_name,'message' => 'file uploaded'];
    }
    else
    {
    return ['status' =>false,'link'=>null,'message' => 'file not uploaded'];
    }

}

if (! function_exists('get_uploaded_image_url') ) {
    function get_uploaded_image_url( $filename='', $dir='', $default_file='placeholder.jpg' )
    {
        $upload_dir = config('global.upload_path');
        if (! empty($dir) ) {
                $dir= config("global.{$dir}");
            }
        if ( !empty($filename) ) {

            $upload_dir = config('global.upload_path');

            if ( \Storage::disk(config('global.upload_bucket'))->exists($upload_dir.$dir.$filename) ) {
              $ar = explode(".",$filename);

              if(end($ar) =="mp4") {
                 //return  asset("{$default_file}");
              }
               return asset(\Storage::url("{$upload_dir}{$dir}{$filename}"));
            }
        }
        if (  !empty($default_file) ) {
            $default_file = asset("{$default_file}");
            return $default_file;
        }



        return \Storage::url("logo.png");
    }
}

function getUserId($row)
{
    if (!is_object($row) || !isset($row->created_at, $row->id)) {
        return 'Invalid data';
    }

    //return 'LKY'.strtotime($row->created_at).$row->id;
    //return 'LKY' . substr(strtotime($row->created_at), -3) . $row->id;
   $paddedId = str_pad($row->id, 4, '0', STR_PAD_LEFT);

    return 'LKY' . $paddedId;
   
   

}
if (!function_exists('get_payment_gateway_name')) {
    function get_payment_gateway_name($gatewayId)
    {
        if (empty($gatewayId) || !is_numeric($gatewayId)) {
            return 'Unknown';
        }

        
        static $cachedGateways = null;

        if ($cachedGateways === null) {
            $cachedGateways = PaymentMethods::pluck('name', 'id')->toArray();
        }

        return $cachedGateways[$gatewayId] ?? 'Unknown';
    }
}

if (!function_exists('format_contest_ref')) {
    function format_contest_ref($ref)
    {
        return 'LKY' . $ref;
    }
}


  function getUserData($request)
    {
        

        return $user = \App\Models\Users::where('access_token', $request->access_token)->first();
    }

function contestStatus($contest_status)
{
    $st = 'Pending';
    if($contest_status == 0 ) {
        $st = 'Pending';
    } else if($contest_status == 1 ) {
        $st = 'Live';
    } else if($contest_status == 2 ) {
        $st = 'Completed';
    }
    return $st;
}
function generate_otp()
{
    return 1234;
    //return rand(1000, 9999);
}

function convert_all_elements_to_string($data=null){
    if($data != null){
          if (is_object($data)) {
            $data = json_decode(json_encode($data), true);
        }

        // 🔧 Convert top-level scalar values to strings
        foreach ($data as $key => &$val) {
            if (!is_array($val) && !is_object($val)) {
                $val = (string)$val;
            }
        }
        
        array_walk_recursive($data, function (&$value, $key) {
            if (! is_object($value) ) {
                $value = (string) $value;
            } else {
                $json = json_encode($value);
                $array = json_decode($json, true);

                array_walk_recursive($array, function (&$obj_val, $obj_key) {
                    $obj_val = (string) $obj_val;
                });

                if (! empty($array) ) {
                    $json = json_encode($array);
                    $value = json_decode($json);
                } else {
                    $value = new stdClass();
                }
            }
        });
    }
    return $data;
}

function getUserDetails($request)
{
    if($request->access_token !='') { 
        
    $current_user  = \App\Models\Users::select('id as user_id','uid','wallet_address','name','first_name','gender','last_name', 'email', 'country_id', 'city_id','dial_code', 'phone_number', 'image','total_earning','wrong_selection_enabled','points','wallet','invitation_code','reg_source','request_wrong_selection_enable','id','birthday','firebase_user_key')->where('access_token', $request->access_token)->first();
    if( $current_user !=null) {
        if($current_user->invitation_code)
            $current_user->invitation_link = url('invitation/'.$current_user->invitation_code); 
        else 
            $current_user->invitation_link  = "";
    }
    }else {
        $current_user  = '';
    }
    return $current_user;
}

function generateuid($id)
{
    return 50000000+$id;
}

function setValidationMesages($validator){
    $errors = $validator->messages();
    $mes = array_filter($errors->toArray());
    $mes = reset(($mes));
    if(isset($mes) && !empty($mes) ){
        $message = $mes[0];
    } else {
        $message = 'Validation error occured';
    }
    return ['errors'=>$errors,'message'=>$message];
}

function find_end_in($datestr)
{
  $ret = ['days'=>"",'hours'=>"",'minutes'=>"","seconds"=>""];

  date_default_timezone_set(config('global.default_timezone'));

  if(strtotime(date('Y-m-d H:i:s')) <= strtotime(date('Y-m-d H:i:s',strtotime($datestr))) ) {

    $first_date = new DateTime($datestr);
    $second_date = new DateTime(date('Y-m-d H:i:s'));
    $difference = $first_date->diff($second_date);
    if($difference->d > 0 ) {       
        $ret['days'] = $difference->d;
    }
    if($difference->h > 0 ) {        
        $ret['hours'] = $difference->h;
    }
    if($difference->i > 0 ) {
        
        $ret['minutes'] = $difference->i;
    }
    if($difference->s > 0 ) {
        $ret['seconds']= $difference->s;
    }

    
  }
  return  $ret;


}

function generateRandomString($length = 10) {
    $characters = '0123456789abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ';
    $charactersLength = strlen($characters);
    $randomString = '';
    for ($i = 0; $i < $length; $i++) {
        $randomString .= $characters[random_int(0, $charactersLength - 1)];
    }
    return $randomString;
}

function getDurationSeconds($file){
   $dur = shell_exec("ffmpeg -i ".$file." 2>&1");
   if(preg_match("/: Invalid /", $dur)){
      return false;
   }
   preg_match("/Duration: (.{2}):(.{2}):(.{2})/", $dur, $duration);
   if(!isset($duration[1])){
      return false;
   }
   $hours = $duration[1];
   $minutes = $duration[2];
   $seconds = $duration[3];
   return $seconds + ($minutes*60) + ($hours*60*60);
}

function getYoutubeVideoDuration($url){
        


        parse_str(parse_url($url,PHP_URL_QUERY),$arr);   
        if(!empty($arr) && array_key_exists('v', $arr)) {
            $video_id=$arr['v']; 
            $api_key = "AIzaSyCrKqkubLdYipEZfrBue5Gt5nTIAgAHhPI";
            $url = "https://www.googleapis.com/youtube/v3/videos?id=" . $video_id . "&key=" . $api_key.'&part=contentDetails' ;
            $json = file_get_contents($url);
            $getData = json_decode( $json , true);  
            if(!empty($getData)) {
                $sDuration =  $getData['items'][0]['contentDetails']['duration'];
                $pFields = "'PT(?:([0-9]+)H)?(?:([0-9]+)M)?(?:([0-9]+)S)?'si";
                if (preg_match($pFields, $sDuration, $aMatch)) {  
                  //Add Up Hours, Minutes, and Seconds
                    $seconds = 0;
                    if(isset($aMatch[1]) && $aMatch[1] > 0 ) {
                        $seconds += $aMatch[1]*3600;
                    }
                    if(isset($aMatch[2]) && $aMatch[2] > 0 ) {
                        $seconds += $aMatch[2]*60;
                    }
                    if(isset($aMatch[3]) && $aMatch[3] > 0 ) {
                        $seconds += $aMatch[3];
                    }
                    return $seconds;
                  //echo  $aMatch[1]*3600 + $aMatch[2]*60 + $aMatch[3];
                }
            }
        }
        return 0;
         


        // $data=@file_get_contents('http://gdata.youtube.com/feeds/api/videos/'.$video_id.'?v=2&alt=jsonc');
        // print_r($data);
        // if (false===$data) return false;

        // $obj=json_decode($data);

        // return $obj->data->duration;
    }

      if (! function_exists('web_date_in_timezone') ) {
        function web_date_in_timezone($date, $format="d M Y h:i A",$server_time_zone="Etc/GMT")
        {
            $timezone = session('user_timezone');
            if(!$timezone){
                $timezone = $server_time_zone;
            }
            $timezone_server    = new DateTimeZone($server_time_zone);
            $timezone_user      = new DateTimeZone($timezone);
            $dt = new DateTime($date, $timezone_server);
            $dt->setTimezone($timezone_user);
            return $dt->format($format);
        }
    }

    function generateContestRef()
    {
        $lastid =  1000;
        $latestContest = \App\Models\Contest::orderBy('id','desc')->limit(1)->first();
        if($latestContest !=null && $latestContest->contest_ref !=null) {
            $lastid = $latestContest->contest_ref;
        } 
        $lastid = $lastid+1;
        return $lastid;

    }

function changeTimeZone($dateString, $timeZoneSource = null, $timeZoneTarget = null)
{
  if (empty($timeZoneSource)) {
    $timeZoneSource = date_default_timezone_get();
  }
  if (empty($timeZoneTarget)) {
    $timeZoneTarget = date_default_timezone_get();
  }

  $dt = new DateTime($dateString, new DateTimeZone($timeZoneSource));
  $dt->setTimezone(new DateTimeZone($timeZoneTarget));

  return $dt->format("Y-m-d H:i:s");
}

