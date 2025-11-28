<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;
use App\Models\Category;
use App\Models\PropertyType;

class DiscountCoupon extends Model
{
    use HasFactory;

    protected $table = 'discount_coupons';

}
