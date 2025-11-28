<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class PropertyMasterList extends Model
{
    protected $table = 'property_master_list';

    protected $fillable =
        [
            'id',
            'property_id',
            'property_type',
            'master_id',
            'value_en',
            'value_ar',
            'created_at',
            'updated_at'
        ];
}
