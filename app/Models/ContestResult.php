<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;
use DB;
class ContestResult extends Model
{
    use HasFactory;

    protected $table = 'contest_result';
    public function contest()
    {
        return $this->hasOne(Contest::class, 'id', 'contest_id');
    }
    public function user()
    {
        return $this->hasOne(Users::class, 'id', 'user_id');
    }
 
}
