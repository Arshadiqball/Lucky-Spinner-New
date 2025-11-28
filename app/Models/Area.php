<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class Area extends Model
{
    use HasFactory;
    protected $table = 'areas';
    
    public function city()
    {
        return $this->belongsTo(City::class, 'city_id', 'id');
    }

    public function properties()
    {
        return $this->hasMany(Property::class, 'area_id', 'id'); 
    }
   
}
