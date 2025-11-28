<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class Wishlist extends Model
{
    protected $table = 'wishlist';

    protected $fillable =
        [
            'id',
            'user_id',
            'property_id',
            'type',
            'created_at',
            'updated_at'
        ];
    public function user()  {
        return $this->belongsTo('App\Models\Users','user_id','id');
    }
    public function property()
    {
        return $this->belongsTo('App\Models\Property','property_id','property_id');
    }
    public function watch()
    {
        return $this->belongsTo('App\Models\Watch','property_id','id');
    }
    public function car()
    {
        return $this->belongsTo('App\Models\Car','property_id','id');
    }
    public function yacht()
    {
        return $this->belongsTo('App\Models\Yacht','property_id','id');
    }
   
}
