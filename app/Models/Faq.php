<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class Faq extends Model
{
    protected $table = "faq";
    public  $fillable = ['title_en','title_ar','desc_en','desc_ar'];
}
