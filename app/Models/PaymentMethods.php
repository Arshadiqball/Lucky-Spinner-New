<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class PaymentMethods extends Model
{
    use HasFactory;
    protected $table = 'payment_methods';
    
   public function getImageAttribute($value){
      return get_uploaded_image_url($value,'payment_image_upload_dir','placeholder.png');
    }
}
