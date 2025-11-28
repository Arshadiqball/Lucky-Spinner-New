<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class RatingReview extends Model
{
    protected $table = 'user_rating_reviews';

    protected $fillable =
        [
            'id',
            'user_id',
            'request_id',
            'ratings',
            'reviews',
            'status',
            'created_at',
            'updated_at',
            'service_provider_id'
        ];

    public function users()  {
        return $this->belongsTo('App\Models\Users','user_id','id')->select(array('id', 'name'));
    }
    public function property()
    {
        return $this->belongsTo('App\Models\Property','property_id','property_id');
    }
}
