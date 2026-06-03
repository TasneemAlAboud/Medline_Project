<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class PayWA extends Model
{
    use HasFactory;
    protected $table='pay_w_a';
    protected $fillable = [
        'id_warehouse',
        'image', 
      
          
    ];
    public function Bill_driver()
    {
        return $this->hasOne(Warehouse::class,'id_warehouse');
    }
}
