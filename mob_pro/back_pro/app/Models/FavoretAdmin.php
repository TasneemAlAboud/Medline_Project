<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class FavoretAdmin extends Model
{
    use HasFactory;
    protected $table='favoret_admin';
    protected $fillable = [
        
        'id_pharma',
        'recommeded',
      
          
    ];
    public function pharma()
    {
        return $this->belongsTo(Pharmacy::class,'id_pharma');
    }
}
