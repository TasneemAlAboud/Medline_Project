<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class PayPH extends Model
{
    use HasFactory;
    protected $table='pay_p_h';
    protected $fillable = [
        'id_pharma',
        'image', 
      
          
    ];
    public function Bill_driver()
    {
        return $this->hasOne(Pharmacy::class,'id_pharma');
    }
}
