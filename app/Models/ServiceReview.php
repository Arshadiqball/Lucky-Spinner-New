<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class ServiceReview extends Model
{
    protected $table = 'user_rating_reviews_service';

    protected $fillable =
        [
            'id',
            'user_id',
            'service_id',
            'ratings',
            'reviews',
            'status',
            'created_at',
            'updated_at'
        ];

    public function users()  {
        return $this->belongsTo('App\Models\Users','user_id','id')->select(array('id', 'name'));
    }
    public function services()
    {
        return $this->belongsTo('App\Models\Service','id','service_id');
    }
}
