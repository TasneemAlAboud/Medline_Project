<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class Favoret extends Model
{
    use HasFactory;
    protected $table='favoret';
    protected $fillable = [
        'id_user', 
        'id_pharma',
        'favoret',
      
          
    ];
    public function user()
    {
        return $this->belongsTo(User::class,'id_user');
    }
    public function pharma()
    {
        return $this->belongsTo(Pharmacy::class,'id_pharma');
    }
}
