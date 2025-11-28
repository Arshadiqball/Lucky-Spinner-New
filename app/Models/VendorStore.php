<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class VendorStore extends Model
{
    protected $table = "vendor_stores";

    public function user()
    {
        return $this->belongsTo(Users::class, 'user_id', 'id');
    }
    
}
