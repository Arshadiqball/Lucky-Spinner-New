<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use DB;

class Transaction extends Model
{
    protected $table      = 'transactions';

    public function customer_booking()  {
        return $this->belongsTo('App\Models\CustomerBooking','customer_booking_id','id');
    }
    
    public function user()  {
        return $this->belongsTo('App\Users','user_id','id');
    }
   
}
