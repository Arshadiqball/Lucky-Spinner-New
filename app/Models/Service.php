<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class Service extends Model
{
    use HasFactory;

    protected $table = 'services';

    public function servicetype()
    {
        return $this->belongsTo(ServiceType::class, 'service_type_id', 'id');
    }
    public function rates()
    {
        return $this->hasMany(ServiceRates::class, 'service_id', 'id');
    }
}
