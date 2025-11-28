<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class GetPoints extends Model
{
    use HasFactory;
    protected $table = 'points_earn_videos';
    public function getVideoFileAttribute($value){
    	if($value !=null)
      		return get_uploaded_image_url($value,'contest_image_upload_dir','placeholder.png');
  		else 
  			return null;
    }
}
