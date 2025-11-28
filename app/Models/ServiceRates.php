<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class ServiceRates extends Model
{
    use HasFactory;
    protected $table = 'service_rates';
    
     public function service()
    {
        return $this->belongsTo(Service::class, 'service_id', 'id');
    }
}
