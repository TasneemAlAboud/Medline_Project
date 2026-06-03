<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class Bill_driver extends Model
{

    use HasFactory;
    protected $table='bill_driver';

    protected $fillable = [
        'id_driver',
        'state_bill',
        'id_bill_user'
     
       
    ];
    
    public function driver()
    {
        return $this->belongsTo(Driver::class,'id_driver');
    }
     
    public function billUser()
    {
        return $this->belongsTo(BillUser::class,'id_bill_user');
    }
}
