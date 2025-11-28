<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class CustomerRequests extends Model
{
    protected $table = "customer_requests";

    public function user()
    {
        return $this->belongsTo(Users::class, 'user_id', 'id');
    }

    public function property()
    {
        return $this->belongsTo(Property::class, 'property_id', 'property_id');
    }
    public function service()
    {
        return $this->belongsTo(Service::class, 'service_id', 'property_id');
    }

}
