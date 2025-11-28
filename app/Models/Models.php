<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class Models extends Model
{
    use HasFactory;
    protected $table = 'car_models';
    protected $primaryKey = 'model_id';

    public function brands()
    {
        return $this->hasOne(Brands::class, 'id', 'make_id');
    }
   
}
