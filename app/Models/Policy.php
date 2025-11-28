<?php

namespace App\Models;
use App;
use Illuminate\Database\Eloquent\Model;

class Policy extends Model
{
    protected  $fillable = ['title_en','title_ar','desc_en','desc_ar'];

    public function getTitleAttribute()
    {
        return $this->{'title_'.App::getLocale()};
    }

    public function getDescriptionAttribute()
    {
        return $this->{'desc_'.App::getLocale()};
    }
}
