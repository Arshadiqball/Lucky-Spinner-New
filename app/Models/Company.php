<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class Company extends Model
{
    use HasFactory;
    protected $table = 'company';
    protected $fillable = [
    	'company_name',
    	'unique_id',
    	'email',
    	'website',
    	'dialcode',
    	'deleted',
    	'location',
    	'telephone',
    	'mobile',
    	'updated_at',
    	'country_id',
        'logo',
        'active'
    ];

    public function getLogoAttribute($value){
      return get_uploaded_image_url($value,'company_image_upload_dir','user.webp');
    }
    public function contests()
    {
        return $this->hasMany(Contest::class, 'company_id', 'id');
    }

}
