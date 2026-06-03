<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class BillUser extends Model
{
    use HasFactory;
    protected $table='bill_user';
    protected $fillable = [
        'id_user',
        'statebill',
        
    ];
    public function user()
    {
        return $this->belongsTo(User::class,'id_user');
    }
    
   
    public function user_request()
    {
     return $this->hasMany(User_request::class);

    }

   
    
    public function userrequestRasheta()
    {
     return $this->hasMany(userRequestRasheta::class);

    }
}
