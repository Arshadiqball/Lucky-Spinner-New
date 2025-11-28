<?php

namespace App\Models;

use Illuminate\Contracts\Auth\MustVerifyEmail;
use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Foundation\Auth\User as Authenticatable;
use Illuminate\Notifications\Notifiable;
use Laravel\Sanctum\HasApiTokens;

class TempUser extends Authenticatable
{
    use HasApiTokens, HasFactory, Notifiable;

    protected $table = 'temp_user';

    /**
     * The attributes that are mass assignable.
     *
     * @var array<int, string>
     */
    protected $fillable = [
        'name',
        'email',
        'password',
        'phone_number',
        'first_name',
        'last_name',
        'device_token',
        'device_type',
        'fcm_token',
        'country_id',
        'city_id',
        'phone_otp',
        'image',
        'wallet_address',
        'user_email',
        'points',
        'wallet',
        'invitation_code'
    ];
    
}
