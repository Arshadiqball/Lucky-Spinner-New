<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use App\Models\Property;
use App\Models\Car;
use App\Models\Watch;
use App\Models\Yacht;


class PaymentController extends Controller
{
    public function receive_payments(REQUEST $request){
        $status = "0";
        $message= "";
        $price = '';
        $wallet_address = '';
        
        $property_id =  $request->property_id;
        $type        =  $request->type;
        
        if($type == 'property'){
            $data = Property::where(['property.property_id'=>$property_id])->join('users','users.id','=','property.user_id')->get();
            if($data->count() > 0 ){
                $item  = $data->first();
                if($item->offer_price > 0){
                    $price = $item->offer_price;
                }else{
                    $price = $item->property_price;
                }
                $wallet_address = $item->wallet_address;
                $status = 1;
               
            }
        }else if($type == 'watch'){
            $data = Watch::where(['watch.id'=>$property_id])->join('users','users.id','=','watch.user_id')->get();
            if($data->count() > 0 ){
                $item  = $data->first();
                if($item->offer_price > 0){
                    $price = $item->offer_price;
                }else{
                    $price = $item->price;
                }
                $wallet_address = $item->wallet_address;
                $status = 1;
            }
        }else if($type == 'yacht'){
            $data = Yacht::where(['yachts.id'=>$property_id])->join('users','users.id','=','yachts.user_id')->get();
            if($data->count() > 0 ){
                $item  = $data->first();
                if($item->offer_price > 0){
                    $price = $item->offer_price;
                }else{
                    $price = $item->price;
                }
                $wallet_address = $item->wallet_address;
                $status = 1;
            }
        }else if($type == 'car'){
             $data = Car::where(['cars.id'=>$property_id])->join('users','users.id','=','cars.user_id')->get();
            if($data->count() > 0 ){
                $item  = $data->first();
                if($item->offer_price > 0){
                    $price = $item->offer_price;
                }else{
                    $price = $item->price;
                }
                $wallet_address = $item->wallet_address;
                $status = 1;
            }
        }else{
            $message = "invalid type";
        }
        if($price == ''){
            $status = "0";
            $message = "Invalid amount";
        }
        if($wallet_address == ''){
            $status = "0";
            $message = "Invalid wallet address";
        }
        echo json_encode(['status'=>$status,'message'=>$message,'price'=>amount_double($price),'wallet_address'=>$wallet_address]);
    }
}