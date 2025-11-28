<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;
use DB;
class Car extends Model
{
    use HasFactory;

    protected $table = 'cars';

    public function category()
    {
        return $this->belongsTo(VehicleCategory::class, 'vehicle_category', 'id');
    }
    public function images()
    {
        return $this->hasMany(PropertyImage::class, 'property_id', 'id')->select([DB::raw("CONCAT('".public_url()."','/',property_images_name) as property_images_name"),'property_id'])->where('property_type','car')->orderBy('sort_order','ASC');
    }
}
