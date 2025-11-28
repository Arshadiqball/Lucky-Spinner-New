<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;
use DB;
class ContestWinner extends Model
{
    use HasFactory;

    protected $table = 'contest_winners';
    public function user()
    {
        return $this->hasOne(Users::class, 'id', 'user_id');
    }
    public function contest()
    {
        return $this->hasOne(Contest::class, 'id', 'contest_id');
    }
}
