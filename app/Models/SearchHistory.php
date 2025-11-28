<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class SearchHistory extends Model
{
    protected $table = "search_history";

    public function user()
    {
        return $this->belongsTo(Users::class, 'search_user_id', 'id');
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
