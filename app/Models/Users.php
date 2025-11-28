<?php
namespace App\Models;

use Illuminate\Contracts\Auth\MustVerifyEmail;
use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Foundation\Auth\User as Authenticatable;
use Illuminate\Notifications\Notifiable;
use Laravel\Sanctum\HasApiTokens;

class Users extends Authenticatable
{
    use HasApiTokens, HasFactory, Notifiable;

    protected $table = 'users';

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
        'gender',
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
        'invitation_code',
        'dial_code',
        'reg_source',
        'login_type'
    ];
    public function store()
    {
        return $this->hasOne(VendorStore::class, 'id', 'store_id');
    }
    public function provider()
    {
        return $this->hasOne(Users::class, 'id', 'providers_id');
    }

    public function staff()
    {
        return $this->hasMany(Users::class, 'providers_id', 'id');
    }
     public function country()
    {
        return $this->hasOne(Country::class, 'country_id', 'country_id');
    }

    public function countryname()
    {
        return $this->hasOne(Country::class, 'country_dial_code', 'dial_code');
    }


  public function city()
    {
        return $this->hasOne(City::class, 'id', 'city_id');
    }
    public function getImageAttribute($value){
      return get_uploaded_image_url($value,'user_image_upload_dir','placeholder.jpg');
    }
    public function payments()
    {
        return $this->hasMany(PaymentReport::class, 'user_id', 'id');
    }
}
