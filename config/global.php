<?php

$config['server_mode']                  = 'live'; //live
$config['site_name']                    = env("APP_NAME",'Lucky Spinner');
$config['sitename']                     = 'Lucky Spinner';
$config['date_timezone']				= 'Asia/Dubai';

$config['default_timezone']				= 'Asia/Dubai';

$config['datetime_format']				= 'd M, Y h:i A';
$config['date_format']					= 'd M, Y';
$config['date_format_excel']			= 'd/m/Y';
$config['default_currency_code']		= 'AED';

$config['upload_bucket']				= 'public';//s3
$config['upload_path']              	= 'uploads/';
$config['company_image_upload_dir']    	= 'company/';
$config['contest_image_upload_dir']    	= 'contest/';
$config['social_image_upload_dir']    	= 'social/';
$config['user_image_upload_dir']    	= 'user/';
$config['payment_image_upload_dir']    	= 'payments/';

$config['gender'] = array('male'=>'Male','female'=>'Female','other'=>'Other');


$config['payments'] = array('1'=>'Paypal','2'=>'Payit','3'=>'Google Pay','4'=>'PayFort','5'=>'Apple Pay','6'=>'Wechat Pay','7'=>'Paytm','8'=>'Skrill','9'=>'Union Pay');

$config['signup_point'] = 20;
$config['reduce_point'] = 5;
$config['reduce_point_contest_join'] = 10;
$config['birthday_point'] = 5;
return $config;
?>
