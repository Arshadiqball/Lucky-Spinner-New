<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class Category extends Model
{
    use HasFactory;
    protected $table = 'category';

    public function getImageAttribute($value)
    {
        if($value)
        {
            return URL::to('/').$value;
        }
        else
        {
            return null;//URL::to('/uploads/placeholder.png');
        }
    }
}
