<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class PropertyType extends Model
{
    use HasFactory;
    protected $table = 'property_types';

    public function getImageAttribute($value)
    {
        if($value)
        {
            return URL::to('/').$value;
        }
        else
        {
            return URL::to('/uploads/placeholder.png');
        }
    }
}
