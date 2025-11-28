<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class PaymentReport extends Model
{
    use HasFactory;
    protected $table = 'payment_report';
    
    public function user()
    {
        return $this->belongsTo(Users::class, 'user_id', 'id');
    }
    
}
