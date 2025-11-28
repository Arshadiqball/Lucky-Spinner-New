<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;
use DB;
class ContestJoin extends Model
{
    use HasFactory;

    protected $table = 'contest_joined';
    public function contest()
    {
        return $this->hasOne(Contest::class, 'id', 'contest_id');
    }
    public function user()
    {
        return $this->hasOne(Users::class, 'id', 'user_id');
    }
 
}
