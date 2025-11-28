<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class YoutubeVideo extends Model
{
    use HasFactory;

    protected $table = 'youtube_video';
    protected $primaryKey = 'video_id';
    public $timestamps = false;
}
