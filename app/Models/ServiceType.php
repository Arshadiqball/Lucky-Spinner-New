<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;
class ServiceType extends Model
{
    use HasFactory;
    protected $table = 'service_types';

    public function getImageAttribute($value)
    {
        if($value)
        {
            return URL::to('/').$value;
        }
        else
        {
            return null;
        }
    }

    public function parent()
    {
        return $this->hasOne(ServiceType::class, 'id', 'parent_id');
    }

    public function childrens()
    {
        return $this->hasMany(ServiceType::class, 'parent_id', 'id');
    }

}
