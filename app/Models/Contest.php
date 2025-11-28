<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;
use DB;
class Contest extends Model
{
    use HasFactory;

    protected $table = 'contests';

  
    public function rounds()
    {
        return $this->hasMany(ContestRounds::class, 'contest_id', 'id');
    }
    public function company()
    {
        return $this->hasOne(Company::class, 'id', 'company_id');
    }

    public function getBannerImageAttribute($value){
      return get_uploaded_image_url($value,'contest_image_upload_dir','contest.png');
    }
    public function getInstagramIconAttribute($value){
        if($value!=null)
            return get_uploaded_image_url($value,'social_image_upload_dir','placeholder.png');
        else 
            return $value;
      
    }
    public function getTwitterIconAttribute($value){
       
         if($value!=null)
            return get_uploaded_image_url($value,'social_image_upload_dir','placeholder.png');
        else 
            return $value;
        
    }
    public function getFacebookIconAttribute($value){
      
       if($value!=null)
            return get_uploaded_image_url($value,'social_image_upload_dir','placeholder.png');
        else 
            return $value;
        
    }
    public function getYoutubeIconAttribute($value){
       
        if($value!=null)
            return get_uploaded_image_url($value,'social_image_upload_dir','placeholder.png');
        else 
            return $value;
        
    }
    public function getWebsiteIconAttribute($value){
       
        if($value!=null)
            return get_uploaded_image_url($value,'social_image_upload_dir','placeholder.png');
        else 
            return $value;
        
    }
    public function joinedpeople()
    {
        return $this->hasMany(ContestJoin::class, 'contest_id', 'id');
    }
     public function winners()
    {
        return $this->hasMany(ContestWinner::class, 'contest_id', 'id');
    }
    public function country()
    {
        return $this->hasOne(Country::class, 'country_id', 'country_id');
    }
    
}
