<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class PropertyImage extends Model
{
    use HasFactory;

    protected $table = 'property_images';
    protected $primaryKey = 'property_images_id';
    public $timestamps = false;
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
