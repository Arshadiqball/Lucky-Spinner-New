<?php

use PHPMailer\PHPMailer\PHPMailer;
use PHPMailer\PHPMailer\Exception;


function public_url()
{
    if (config('app.url') == 'http://127.0.0.1:8000') {
        return str_replace('/public', '', config('app.PUBLIC_URL'));
    }
    return config('app.PUBLIC_URL');
}

function image_bulk_upload($request,$model = 'category',$file_name ='banner_image', $mb_file_size = 5)
{
    $response=[];
    if($request->hasfile($file_name))
    {
       foreach($request->file($file_name) as $key=> $file)
       {
       $response[]= file_save($file,$model,$file_name, $mb_file_size);
           
       }
       return $response;
    }
    return array(['status' =>false,'link'=>null,'message' => 'Unable to upload file']);
}

function image_upload($request,$model = 'category',$file_name ='banner_image', $mb_file_size = 5)
{
    $status = 1;

    if($request->file($file_name ))
    {
        $file = $request->file($file_name);
        return  file_save($file,$model,$file_name, $mb_file_size);
       
    }
    return ['status' =>false,'link'=>null,'message' => 'Unable to upload file'];
}

function file_save($file,$model = 'category',$file_name ='banner_image', $mb_file_size = 5)
{
     try {
        //validateSize
        $precision = 2;
        $size = $file->getSize();
        $height_width = getimagesize($file->getRealPath());

        // 645 * 375
        // if((isset($height_width[0]) && $height_width[0] == 645 &&  isset($height_width[1]) && $height_width[1] == 375) == false){
        //     return redirect()->back()->with('error', 'Banner Image size should be 645 * 375. Current image size is '.$height_width[3]);
        // }
        $size = (int) $size;
        $base = log($size) / log(1024);
        $suffixes = array(' bytes', ' KB', ' MB', ' GB', ' TB');
        $dSize = round(pow(1024, $base - floor($base)), $precision) . $suffixes[floor($base)];

        $aSizeArray = explode(' ', $dSize);
        if ($aSizeArray[0] > $mb_file_size && ($aSizeArray[1] == 'MB' || $aSizeArray[1] == 'GB' || $aSizeArray[1] == 'TB')) {
            return ['status' =>false,'link'=>null,'message' => 'Image size should be less than equal '.$mb_file_size.' MB'];
        }
        // rename & upload files to upload folder
        $name =  uniqid() . '_' . time() . '.' . $file->getClientOriginalExtension();
        $path = public_path() . '/uploads/'.$model.'/';
        $file->move($path, $name);

        $image_url = '/uploads/'.$model.'/' . $name;
        
        return ['status' =>true,'link'=>$image_url,'message' => 'file uploaded'];

    } catch (\Exception $e) {
        return ['status' =>false,'link'=> null ,'message' => $e->getMessage()];
    }
}


?>
