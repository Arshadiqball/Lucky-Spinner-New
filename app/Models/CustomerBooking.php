<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class CustomerBooking extends Model
{
    protected $table = "customer_bookings";


     public $status_types = [
        'pending'       => 'Pending',
        'confirmed'     => 'Confirmed',
        'rejected'      => 'Rejected',
        'accepted'      => 'Accepted',
        'approved'      => 'Approved',
        'inprogress'    => 'In Progress',
        'completed'     => 'Completed'
    ];


    public function user()
    {
        return $this->belongsTo(Users::class, 'user_id', 'id');
    }

    public function property()
    {
        return $this->belongsTo(Property::class, 'property_id', 'property_id');
    }
    public function car()
    {
        return $this->belongsTo(Car::class, 'property_id', 'id');
    }
    public function yacht()
    {
        return $this->belongsTo(Yacht::class, 'property_id', 'id');
    }
    public function watch()
    {
        return $this->belongsTo(Watch::class, 'property_id', 'id');
    }
    
    public function transaction()
    {
        return $this->hasMany(Transaction::class, 'id', 'customer_booking_id');
    }

}
