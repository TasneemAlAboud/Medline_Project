<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class User_request extends Model
{
    use HasFactory;
    protected $table='user_request';
    protected $fillable = [
        'id_user',
        'bill_user_id',
    ];
    

   

    public function billuser()
    {
        return $this->belongsTo(BillUser::class,'bill_user_id');
    }

    
    public function user()
    {
        return $this->belongsTo(User::class,'id_user');
    }
    
    public function BreakUserRequestMedicinePh()
    {
     return $this->hasMany(Break_user_request_medicine_ph::class);

    }
}
