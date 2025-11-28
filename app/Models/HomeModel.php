<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use DB;

class HomeModel extends Model
{   
    public static function get_premium_properties($where=[]){
        $properties = DB::table('property')->select('property.*','vehicle_type_name')->join('vehicle_types','vehicle_types.vehicle_type_id','=','category_type')->where($where)->orderBy('property_created_date','desc');
        return $properties;
    }
}
