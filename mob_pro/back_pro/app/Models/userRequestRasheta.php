<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class userRequestRasheta extends Model
{
    use HasFactory;
    protected $table='user_request_rasheta';
    protected $fillable = [
        'id_user',
        'bill_user_id',
        'image_rasheta',
        'id_pharma',
    ];
    
    public function billuser()
    {
        return $this->belongsTo(BillUser::class,'bill_user_id');
    }
    public function pharma()
    {
        return $this->belongsTo(Pharmacy::class,'id_pharma');
    }
    public function user()
    {
        return $this->belongsTo(User::class,'id_user');
    }
}
