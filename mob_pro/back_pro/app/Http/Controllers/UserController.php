<?php

namespace App\Http\Controllers;
use  App\Models\User;
use Illuminate\Http\Request;
use  App\Models\ValuationDr;
use  App\Models\ValuationPh;
use  App\Models\Pay;
use  App\Models\Complaint_user;
use  App\Models\Bill_driver;
use  App\Models\Pin;
use  App\Models\Driver;
use  App\Models\Favoret;
use  App\Models\AddressDriver;
use App\Models\Break_pharma_medicine;
use Illuminate\Support\Facades\Hash;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Facades\DB;
use App\Models\Pharmacy;
use App\Http\Controllers\FileController as FileController;
use App\Models\PayPH;
use App\Models\PayWA;
use App\Models\userRequestRasheta;
use App\Models\User_request;
use App\Models\BillUser;
use App\Models\AddressUser;

use App\Models\Break_user_request_medicine_ph;
use App\Models\Pharma_medicine;
use App\Models\Address;
use App\Models\AddressPharma;
use App\Models\FavoretAdmin;

class UserController extends FileController
{

    public function addAddressuser(Request $request)
    {
        $f = Auth::user();
        $ff = $f->id;
        echo"$ff";
        $request->validate([
            'Governorate_name' => 'required',
            'Area_name' => 'required',
            'street_name' => 'required',
        ]);
        
        $data = new AddressUser();
        $data->id_user = $f->id;
        $data->street_name = $request->street_name;
        $data->Area_name = $request->Area_name;
        $data->Governorate_name = $request->Governorate_name;
        $data->save();
        
        return response()->json(['message' => 'address user saved successfully'], 200);
    }
    
    
/////////

public function deleteAddressUser($id)
{
$d=AddressUser::where('id',$id)->get()->first();
$d->delete();
return response()->json(['message' => 'address user delete successfully'], 200);
}
//////////
public function updateAddressUser(Request $request,$id)
{ $address = AddressUser::where('id', $id)->update($request->all());

    return response()->json(['data' => $address, 'message' => "updated", 200]);
}






public function imagePayph(Request $request)
{
    $S=Auth::user();
    $r=$S->id;
    $data=$request->validate([
        
        'image'=>'required',
   
        ]);
    $image1 = $request->file('image');
    $cvName1 = $image1->getClientOriginalName();
    $cvPath1 = $image1->storeAs('public/uploads', $cvName1);

    $pay=PayPH::create([
        'id_pharma'=>$r,
        'image'=>$cvPath1,
        ]);
        return response( ['message'=>'successfully',201]);
}

public function imagePaywa(Request $request)
{
    $S=Auth::user();
    $r=$S->id;
    $data=$request->validate([
        
        'image'=>'required',
   
        ]);
    $image1 = $request->file('image');
    $cvName1 = $image1->getClientOriginalName();
    $cvPath1 = $image1->storeAs('public/uploads', $cvName1);

    $pay=PayWA::create([
        'id_warehouse'=>$r,
        'image'=>$cvPath1,
        ]);
        return response( ['message'=>'successfully',201]);
}


public function showPayWA()
{
$o=PayWA::all();

return response( [$o,201]);
}

public function showPayPH()
{
$o=PayPH::all();

return response( [$o,201]);
}



    public function register(Request $request)
    {
        
     $data=$request->validate([
     'FirstName'=>'required|string|max:191',
     'lastName'=>'required|string|max:191',
     'email'=>'required|email|max:191|unique:users,email',
     'password'=>'required|string',
     'UsPhone'=>'required|string|regex:/^09[0-9]{8}$/',
     'image'=>'required',

     ]);

     $image1 = $request->file('image');
     $cvName1 = $image1->getClientOriginalName();
     $cvPath1 = $image1->storeAs('public/uploads', $cvName1);
 
         
     $user=User::create([
         'FirstName'=>$data['FirstName'],
         'lastName'=>$data['lastName'],
         'email'=>$data['email'],
         'image'=>$cvPath1,
         'password'=>Hash::make($data['password']),       
         'UsPhone'=>$data['UsPhone'],

     ]);

       
     $token = $user->createToken('ghaidaaProjectToken')->plainTextToken;

     $response=[
     'user'=>$user,
     'token'=>$token,

     ];
     
 return response( $response,201);


    }

///////////////////2
    
    public function loginUser(Request $request)
    {
        $fields = $request->validate([
            'email' => 'required|string',
            'password' => 'required|string'
        ]);

        // Check email
        $user = User::where('email', $fields['email'])->first();

        // Check password
        if (!$user || !Hash::check($fields['password'], $user->password)) {
            return response([
                'message' => 'Password is worng or email'
            ], 401);
        }
        $token = $user->createToken('myapptoken')->plainTextToken;

        $response = [
            'user' => $user,
            'token' => $token
        ];

        return response($response, 201);
    }

   ////////////3

    public function logoutUser(Request $request)
    {
        $request->user()->tokens()->delete();

        return response()->json([
            'message' => 'Logged out successfully'
        ]);
    }
    public function valuationDr(Request $request)
    {
     $user=Auth::user();
     $user1=$user->id;
        $req = $request->validate([
            'id_driver' => 'required',
            'id_star' => 'required',
           
        ]);

        $data=ValuationDr::create([
            'id_driver'=>$req['id_driver'],
            'id_star'=>$req['id_star'],
           
            'id_user'=>$user1,
            
        ]);

        return response()->json([
            'message' => 'valuation Driver successfully'], 200);

    } 


    public function valuationPh(Request $request)
    {
     $user=Auth::user();
     $user1=$user->id;
        $req = $request->validate([
            'id_pharma' => 'required',
            'id_star' => 'required',
           
        ]);

        $data=ValuationPh::create([
            'id_pharma'=>$req['id_pharma'],
            'id_star'=>$req['id_star'],
           
            'id_user'=>$user1,
            
        ]);

        return response()->json([
            'message' => 'valuation Pharmacy successfully'], 200);

    } 


    ////////////////
    ////////////////////////////
   /* 
public function countStarOne()
{
    $count1 = ValuationDr::where('id_star', 1)->count();
    $count2 = ValuationDr::where('id_star', 2)->count();
    $count3 = ValuationDr::where('id_star', 3)->count();
    $count4 = ValuationDr::where('id_star', 4)->count();
    $count5 = ValuationDr::where('id_star', 5)->count();
    $max_count = max($count1, $count2, $count3, $count4, $count5);
   

}*/

public function countStarOne($id)
{
    $counts = ValuationDr::where('id_driver',$id)->select('id_star', DB::raw('count(*) as count'))
        ->groupBy('id_star')
        ->orderBy('count', 'desc')
        ->first();

    return [
        'count' => $counts->count,
        'id_star' => $counts->id_star,
    ];
}


////////////////

public function countStarTwo($id)
{
    $counts = ValuationPh::where('id_pharma',$id)->select('id_star', DB::raw('count(*) as count'))
        ->groupBy('id_star')
        ->orderBy('count', 'desc')
        ->first();

    return [
        'count' => $counts->count,
        'id_star' => $counts->id_star,
    ];
}



//......................................................................................
public function ShowPharmaProfile()
{
  $id1=Auth::user();
  $id=$id1->id;
   $data = User::where('id',$id)->get()->first();
   return  response()->json($data,200);


}

public function updateprofileUser(Request $request)
    { $id = Auth::id();
        $user = User::where('id', $id)->update($request->all());
        return response()->json(['data' => $user, 'message' => "updated", 200]);
    }

//......................................................................................................

// public function searchByNamepharma(Request $request)
// {

//     $pharma = Pharmacy::where('PhName', $request->PhName)->get();

//     return response()->json(['data' => $pharma, 'message' => "updated", 200]);
    

// }
public function searchByNamepharma(Request $request)
{
    $d="accept";
    $pharma = Pharmacy::where('state3',$d)->where('PhName', 'LIKE', '%' . $request->PhName . '%')->get();
    return response()->json(['data' => $pharma, 'message' => "updated"], 200);
}







///////////////////
////////////////////////
//////////////////////////////
////////////
public function ShowBillAccepectbyPharma()
{
    $f=Auth::user();
    $idd=$f->id;

    $bills = BillUser::where('statebill', 'accept')->get();

    if ($bills->isEmpty()) {
        return ["message" => "لا توجد فواتير بهذا الحالة"];
    }

    $output = [];

    foreach ($bills as $bill) {
        $billInfo = [
            "Bill_ID" => $bill->id,
            "medicine" => [],
            "rasheta_user" => [],
            "Address_user" => []
        ];
        $requests = User_request::where('bill_user_id', $bill->id)->get();
        $quantety_requests = [];
        foreach ($requests as $request) {
            $b = Break_user_request_medicine_ph::where('id_user_request', $request->id)->first();
            if ($b) {
                $quantety_requests[] = $b->quantety;
                $x = $b->id_ph_medicine;
                $r = Break_pharma_medicine::where('id_ph_medicine', $x)->first();
                $rr = $r->id_pharma;
                if($idd==$rr){
                $bm = Pharma_medicine::where('id', $x)->first();
                
                    $billInfo["medicine"][] = $bm;
                }
            }
        }

        $userRequestRasheta = userRequestRasheta::where('bill_user_id', $bill->id)->get();
        foreach ($userRequestRasheta as $rasheta) {
            if($idd==$rr){
                $billInfo["rasheta_user"][] = $rasheta;}
            
        }

        $address = Address::where('id_bill_user', $bill->id)->get();
        foreach ($address as $addr) {
            if ($idd == $rr) {
                $billInfo["Address_user"][] = $addr;
            }
        }
        
        $output[] = [
            "Bill_ID" => $bill->id,
            "data" => $billInfo,
            "quantety_request" => $quantety_requests
        ];
    
    }
    return ["data" => $output];
}
///////////////////
////////////////////////
//////////////////////////////
 ////////////
 public function ShowBillNotYetDeterminedbyPharma()
{
    $f=Auth::user();
    $idd=$f->id;

    $bills = BillUser::where('statebill', 'NotYetDetermined')->get();

    if ($bills->isEmpty()) {
        return ["message" => "لا توجد فواتير بهذا الحالة"];
    }

    $output = [];

    foreach ($bills as $bill) {
        $billInfo = [
            "Bill_ID" => $bill->id,
            "medicine" => [],
            "rasheta_user" => [],
            "Address_user" => []
        ];
        $requests = User_request::where('bill_user_id', $bill->id)->get();
        $quantety_requests = [];
        foreach ($requests as $request) {
            $b = Break_user_request_medicine_ph::where('id_user_request', $request->id)->first();
            if ($b) {
                $quantety_requests[] = $b->quantety;
                $x = $b->id_ph_medicine;
                $r = Break_pharma_medicine::where('id_ph_medicine', $x)->first();
                $rr = $r->id_pharma;
                if($idd==$rr){
                $bm = Pharma_medicine::where('id', $x)->first();
                
                    $billInfo["medicine"][] = $bm;
                }
            }
        }

        $userRequestRasheta = userRequestRasheta::where('bill_user_id', $bill->id)->get();
        foreach ($userRequestRasheta as $rasheta) {
            if($idd==$rr){
                $billInfo["rasheta_user"][] = $rasheta;}
            
        }

        $address = Address::where('id_bill_user', $bill->id)->get();
        foreach ($address as $addr) {
            if ($idd == $rr) {
                $billInfo["Address_user"][] = $addr;
            }
        }
        
        $output[] = [
            "Bill_ID" => $bill->id,
            "data" => $billInfo,
            "quantety_request" => $quantety_requests
        ];
    
    }
    return ["data" => $output];
}
  

///////////////////
////////////////////////
//////////////////////////////
 ////////////
 public function ShowBillnotAccepectbyPharma()
{
    $f=Auth::user();
    $idd=$f->id;

    $bills = BillUser::where('statebill', 'disallow')->get();

    if ($bills->isEmpty()) {
        return ["message" => "لا توجد فواتير بهذا الحالة"];
    }

    $output = [];

    foreach ($bills as $bill) {
        $billInfo = [
            "Bill ID" => $bill->id,
            "medicine" => [],
            "rasheta user" => [],
            "Address user" => []
        ];
        $requests = User_request::where('bill_user_id', $bill->id)->get();
        $quantety_requests = [];
        foreach ($requests as $request) {
            $b = Break_user_request_medicine_ph::where('id_user_request', $request->id)->first();
            if ($b) {
                $quantety_requests[] = $b->quantety;
                $x = $b->id_ph_medicine;
                $r = Break_pharma_medicine::where('id_ph_medicine', $x)->first();
                $rr = $r->id_pharma;
                if($idd==$rr){
                $bm = Pharma_medicine::where('id', $x)->first();
                
                    $billInfo["medicine"][] = $bm;
                }
            }
        }

        $userRequestRasheta = userRequestRasheta::where('bill_user_id', $bill->id)->get();
        foreach ($userRequestRasheta as $rasheta) {
            if($idd==$rr){
                $billInfo["rasheta user"][] = $rasheta;}
            
        }

        $address = Address::where('id_bill_user', $bill->id)->get();
        foreach ($address as $addr) {
            if ($idd == $rr) {
                $billInfo["Address user"][] = $addr;
            }
        }
        
        $output[] = [
            "Bill ID" => $bill->id,
            "data" => $billInfo,
            "quantety_request" => $quantety_requests
        ];
    
    }
    return ["data" => $output];
}

// public function equalityPIN(Request $request)
// {
//     $req = $request->validate([
//         'PIN' => 'required',
//         'id_billDriver' => 'required',
//     ]);

//     $r = Pin::where('id_billDriver', $request->id_billDriver)->first();

//     if ($r && $r->PIN == $request->PIN) {
//         return response()->json(["message" => "true PIN"], 200);
//     }

//     return response()->json(["message" => "error PIN"], 403);
// }

public function equalityPIN(Request $request)
{
    $req = $request->validate([
        'PIN' => 'required',
        'id_bill_user' => 'required',
    ]);
    $ff=Bill_driver::where('id_bill_user',$request->id_bill_user)->first();
   $f=$ff->id;
    $r = Pin::where('id_billDriver', $f)->first();

    if ($r && $r->PIN == $request->PIN) {
        return response()->json(["message" => "true PIN"], 200);
    }

    return response()->json(["message" => "error PIN"], 403);
}



public function showpharmawithaddress()
{
    $x = 'accept';

    $pharmacies = Pharmacy::where('state3', $x)->get();

    $output = [];

    foreach ($pharmacies as $pharmacy) {
        $pharmacyId = $pharmacy->id;
        $address = AddressPharma::where('id_pharma', $pharmacyId)->first();
        $pharmacyDetails = Pharmacy::where('id', $pharmacyId)->first();

        $output[] = [
            'pharmacy' => $pharmacyDetails->toArray() + $address->toArray(),
             
        ];
    }

    return response()->json(["message" => $output], 200);
}
////////////////
//addFavoret
public function addFavoret($id)
{
$e=Auth::user();
$r=$e->id;

$l='yes';
$pay=Favoret::create([
    'id_pharma'=>$id,
    'id_user'=>$r,
    'favoret'=>$l
    ]);
    return response( ['message'=>'successfully add Favoret',201]);
}

////////
//showfavoretbyUser
public function showFavoritesByUser() {
    $e = Auth::user();
    $r = $e->id;
    $output = [];
    $x = Favoret::where('id_user', $r)->get();
    
    if($x->isEmpty()) {
        return response(['message' => 'not found'], 201);
    }
    
    foreach ($x as $xx) {
        $rr = $xx->favoret;
        $pharmacyId = $xx->id_pharma;
        $address = AddressPharma::where('id_pharma', $pharmacyId)->first();
        $pharmacyDetails = Pharmacy::where('id', $pharmacyId)->first();

        if($address && $pharmacyDetails) {
            $output[] = [
                'pharmacy' => array_merge($pharmacyDetails->toArray(), $address->toArray(), ['favoret' => $rr]),
            ];
        }
    }

    return response(['message' => $output], 201);
}




public function showfavoretbyUserAdmin() {
    $output = [];
    $x = FavoretAdmin::all();

    foreach ($x as $xx) {
        $rr = $xx->recommeded;
        $pharmacyId = $xx->id_pharma;
        $address = AddressPharma::where('id_pharma', $pharmacyId)->first();
        $pharmacyDetails = Pharmacy::where('id', $pharmacyId)->first();

        // Make sure all arguments passed to array_merge are arrays
        $output[] = [
            'pharmacy' => array_merge($pharmacyDetails->toArray(), $address->toArray(), ['recommeded'=>$rr])
        ];
    }

    return response(['message' => $output], 201);
}


public function deletFavoret($id)
{
$f=Auth::user();
$t=$f->id;
    $s=Favoret::where('id_pharma',$id)->where('id_user',$t)->delete();
    return response(['message' => 'successfully delete favoret'], 201);
}


public function deletFavoretAdmin($id)
{
$f=Auth::user();
$t=$f->id;
    $s=FavoretAdmin::where('id_pharma',$id)->delete();
    return response(['message' => 'successfully delete favoret Admin'], 201);
}





//////////////////////////////////////////////
// public function ShowAcceptDriverbyUser()
// {
//     $f = Auth::user();
//     $idd = $f->id;
//  $r="accept";
// $c=Bill_driver::where('state_bill',$r)->get();
// foreach($c as $x){
// $e=$x->id_bill_user;



// $bills = BillUser::where('id',$e)->where('id_user',$idd)->get();
// }
//     if ($bills->isEmpty()) {
//         return ["message" => "لا توجد فواتير بهذا الحالة"];
//     }

//     $output = [];

//     foreach ($bills as $bill) {
      
       
//         $billInfo = [
//             "Bill ID" => $bill->id,
//             "medicine" => [],
//             "rasheta user" => [],
//             "Address pharma" => []
//         ];
//         $requests = User_request::where('bill_user_id', $bill->id)->get();
//         $quantety_requests = [];
//         foreach ($requests as $request) {
            
//             $b = Break_user_request_medicine_ph::where('id_user_request', $request->id)->first();
//             if ($b) {
//                 $quantety_requests[] = $b->quantety;
//                 $x = $b->id_ph_medicine;
               
//                     $r = Break_pharma_medicine::where('id_ph_medicine', $x)->first();
//                     $do=$r->id_pharma;
//                     $bm = Pharma_medicine::where('id', $x)->first();
                    
//                     if ($bm) {
//                         $billInfo["medicine"][] = $bm;
//                     }
                
//             }
//         }
  
//         $userRequestRasheta = userRequestRasheta::where('bill_user_id', $bill->id)->get();
//         foreach ($userRequestRasheta as $rasheta) {
        
//                 $billInfo["rasheta user"][] = $rasheta;
            
//         }

//         $address = AddressPharma::where('id_pharma', $do)->get();
//         foreach ($address as $addr) {
            
//                 $billInfo["Address pharma"][] = $addr;
//                 $x=$addr->id_pharma;
//                 $ccc=Pharmacy::where('id',$x)->get();
            
//         }

//         $output[] = [
//             "Bill ID" => $bill->id,
//             "data" => $billInfo,
//             "quantety_request" => $quantety_requests,
//             "info pharma "=>$ccc
//         ];
//     }

//     return ["data" => $output];


// }
public function ShowAcceptDriverbyUser()
{
    $user = Auth::user();
    $userId = $user->id;
    $acceptedState = "accept";

    // استرجاع جميع الفواتير التي في حالة قبول
    $billDrivers = Bill_driver::where('state_bill', $acceptedState)->get();
    $output = [];

    foreach ($billDrivers as $driverBill) {
        $billId = $driverBill->id_bill_user;
        $driverId = $driverBill->id_driver;

        // جلب معلومات PIN
        $pinRecord = Pin::where('id_billDriver', $driverBill->id)->first();
        $pin = $pinRecord ? $pinRecord->PIN : null;

        // جلب الفواتير الخاصة بالمستخدم
        $bills = BillUser::where('id', $billId)->where('id_user', $userId)->get();

        foreach ($bills as $bill) {
            $billInfo = [
                "Bill ID" => $bill->id,
                "medicine" => [],
                "rasheta user" => [],
                "Address pharma" => [],
                "Address driver" => []
            ];
            $quantityRequests = [];
            $pharmacyIds = []; // لتحميل معرّفات الصيدليات
            $pharmacyId = null; // تعريفه كقيمة ابتدائية

            // جلب الطلبات للمستخدم
            $requests = User_request::where('bill_user_id', $bill->id)->get();

            foreach ($requests as $request) {
                $userRequestMedicine = Break_user_request_medicine_ph::where('id_user_request', $request->id)->first();
                if ($userRequestMedicine) {
                    $quantityRequests[] = $userRequestMedicine->quantety;
                    $pharmacyMedicineId = $userRequestMedicine->id_ph_medicine;

                    // الحصول على معلومات الدواء
                    $pharmaMedicine = Pharma_medicine::find($pharmacyMedicineId);
                    if ($pharmaMedicine) {
                        $billInfo["medicine"][] = $pharmaMedicine;
                    }

                    // الحصول على id للصيدلية
                    $pharmaRecord = Break_pharma_medicine::where('id_ph_medicine', $pharmacyMedicineId)->first();
                    if ($pharmaRecord) {
                        $pharmacyId = $pharmaRecord->id_pharma; // تعيين القيمة إذا كانت موجودة
                        $pharmacyIds[] = $pharmacyId; // إضافة المعرف إلى المصفوفة
                    }
                }
            }

            // جلب معلومات الراشيتات
            $userRequestRasheta = userRequestRasheta::where('bill_user_id', $bill->id)->get();
            foreach ($userRequestRasheta as $rasheta) {
                $billInfo["rasheta user"][] = $rasheta;
                if ($rasheta->id_pharma) {
                    $pharmacyIds[] = $rasheta->id_pharma; // جمع معرّفات الصيدليات من الراشيتات
                }
            }

            // جلب عناوين الصيدلية
            if (!empty($pharmacyIds)) {
                $pharmacyAddresses = AddressPharma::whereIn('id_pharma', $pharmacyIds)->get();
                foreach ($pharmacyAddresses as $address) {
                    
                    $billInfo["Address pharma"][] = $address;
                   

                }
                $c=$address->id_pharma;
               // echo"$c";
            }
          
            $cc= Pharmacy::where('id',$c)->get()->first();

            // جلب عناوين السائقين
            $driverAddresses = AddressDriver::where('id_driver', $driverId)->get();
            foreach ($driverAddresses as $driverAddress) {
                $billInfo["Address driver"][] = $driverAddress;
            }

            // إضافة البيانات إلى المخرجات
            $output[] = [
                "Bill ID" => $bill->id,
                "data" => $billInfo,
                "quantety_request" => $quantityRequests,
                "info pharma" => $cc,//$billInfo["medicine"], // معلومات الأدوية
                "info driver" => $billInfo["Address driver"], // معلومات السائقين
                "pin" => $pin
            ]; 
        }
    }

    

    if (empty($output)) {
        return ["message" => "لا توجد فواتير بهذا الحالة"];
    }

    return ["data" => $output];
}





















////////////////////////

// ////////////////////////
// public function ShowBillacceUserbyUser()
// {
//     $user = Auth::user();
//     $userId = $user->id;

//     $bills = BillUser::where('statebill', 'accept')
//                     ->where('id_user', $userId)
//                     ->get();

//     if ($bills->isEmpty()) {
//         return ["message" => "لا توجد فواتير بهذه الحالة"];
//     }

//     $output = [];

//     foreach ($bills as $bill) {
//         $billInfo = [
//             "Bill ID" => $bill->id,
//             "medicine" => [],
//             "rasheta users" => [],
//             "Address pharma" => []
//         ];

//         $requests = User_request::where('bill_user_id', $bill->id)->get();
//         $quantity_requests = [];

//         foreach ($requests as $request) {
//             $break_user_request = Break_user_request_medicine_ph::where('id_user_request', $request->id)->first();

//             if ($break_user_request) {
//                 $quantity_requests[] = $break_user_request->quantety;
//                 $pharmacy_medicine_id = $break_user_request->id_ph_medicine;

//                 $break_pharma_medicine = Break_pharma_medicine::where('id_ph_medicine', $pharmacy_medicine_id)->first();
//                 $pharmacy_id = $break_pharma_medicine->id_pharma;
//                 $pharmacy_medicine = Pharma_medicine::where('id', $pharmacy_medicine_id)->first();

//                 if ($pharmacy_medicine) {
//                     $billInfo["medicine"][] = $pharmacy_medicine;
//                 }
//             }
//         }

//         $user_request_rashetas = userRequestRasheta::where('bill_user_id', $bill->id)->get();

//         foreach ($user_request_rashetas as $rasheta) {
//             $billInfo["rasheta users"][] = $rasheta;
//         }

//         $pharmacy_addresses = AddressPharma::where('id_pharma', $pharmacy_id)->get();

//         foreach ($pharmacy_addresses as $address) {
//             $billInfo["Address pharma"][] = $address;
//             $pharmacy_id = $address->id_pharma;
//             $pharmacy = Pharmacy::where('id', $pharmacy_id)->get();
//         }

//         $bill_driver = Bill_driver::where('id_bill_user', $bill->id)
//                                 ->where('state_bill', 'accept')
//                                 ->first();

//         if (!$bill_driver) {
            
          
//             $output[] = [
//                 "Bill ID" => $bill->id,
//                 "data" => $billInfo,
//                 "quantity_requests" => $quantity_requests,
//                 "pharmacy_info" => $pharmacy
//             ];
        
//     }}

//     return ["data" => $output];
// }



////////////////////////
public function ShowBillacceUserbyUser()
{
    $user = Auth::user();
    $userId = $user->id;

    // استرجاع الفواتير التي تم قبولها
    $bills = BillUser::where('statebill', 'accept')
                     ->where('id_user', $userId)
                     ->get();

    if ($bills->isEmpty()) {
        return ["message" => "لا توجد فواتير بهذه الحالة"];
    }

    $output = [];

    foreach ($bills as $bill) {
        $billInfo = [
            "Bill ID" => $bill->id,
            "medicine" => [],
            "rasheta user" => [],
            "Address pharma" => []
        ];

        $requests = User_request::where('bill_user_id', $bill->id)->get();
        $quantity_requests = [];
        $pharmacy_id = null; // تعريف المتغير هنا

        foreach ($requests as $request) {
            $break_user_request = Break_user_request_medicine_ph::where('id_user_request', $request->id)->first();

            if ($break_user_request) {
                $quantity_requests[] = $break_user_request->quantety;
                $pharmacy_medicine_id = $break_user_request->id_ph_medicine;

                // جلب معلومات الأدوية والصيدليات
                $break_pharma_medicine = Break_pharma_medicine::where('id_ph_medicine', $pharmacy_medicine_id)->first();
                if ($break_pharma_medicine) {
                    $pharmacy_id = $break_pharma_medicine->id_pharma; // تحديث id_pahrma
                    $pharmacy_medicine = Pharma_medicine::where('id', $pharmacy_medicine_id)->first();

                    if ($pharmacy_medicine) {
                        $billInfo["medicine"][] = $pharmacy_medicine;
                    }
                }
            }
        }

        // جلب المعلومات من الراشيتات
        $user_request_rashetas = userRequestRasheta::where('bill_user_id', $bill->id)->get();
        $db = null; // تعريف المتغير هنا

        foreach ($user_request_rashetas as $rasheta) {
            $billInfo["rasheta user"][] = $rasheta;
            $db = $rasheta->id_pharma; // تحديث المتغير db
        }

        // جلب عناوين الصيدليات
        $pharmacy_addresses_query = AddressPharma::where('id_pharma', $pharmacy_id);

        if ($db) {
            $pharmacy_addresses_query->orWhere('id_pharma', $db); // إضافة الشرط الثاني إذا كان db موجود
        }
        
        $pharmacy_addresses = $pharmacy_addresses_query->get();

        foreach ($pharmacy_addresses as $address) {
            $billInfo["Address pharma"][] = $address;
            $pharmacy_id_from_address = $address->id_pharma; // استخدام اسم متغير منفصل لتجنب التداخل
            $pharmacy_info = Pharmacy::where('id', $pharmacy_id_from_address)->first();
            if ($pharmacy_info) {
                $billInfo["info pharma"][] = $pharmacy_info; // إضافة معلومات الصيدلية
            }
        }

        // جلب سائق الفاتورة
        $bill_driver = Bill_driver::where('id_bill_user', $bill->id)
                                  ->where('state_bill', 'accept')
                                  ->first();

        // إذا لم يكن هناك سائق، اضف الفاتورة إلى المخرجات
        if (!$bill_driver) {
            $output[] = [
                "Bill ID" => $bill->id,
                "data" => $billInfo,
                "quantety_request" => $quantity_requests,
                
            ];
        }
    }

    return ["data" => $output];
}

////////////////

public function ShowBilldisUserbyUser()
{
    $f = Auth::user();
    $idd = $f->id;

    $bills = BillUser::where('statebill', 'disallow')->where('id_user',$idd)->get();
   
    if ($bills->isEmpty()) {
        return ["message" => "لا توجد فواتير بهذا الحالة"];
    }

    $output = [];

    foreach ($bills as $bill) {
      
       
        $billInfo = [
            "Bill ID" => $bill->id,
            "medicine" => [],
            "rasheta user" => [],
            "Address pharma" => []
        ];
        $requests = User_request::where('bill_user_id', $bill->id)->get();
        $quantety_requests = [];
        foreach ($requests as $request) {
            
            $b = Break_user_request_medicine_ph::where('id_user_request', $request->id)->first();
            if ($b) {
                $quantety_requests[] = $b->quantety;
                $x = $b->id_ph_medicine;
               
                    $r = Break_pharma_medicine::where('id_ph_medicine', $x)->first();
                    $do=$r->id_pharma;
                    $bm = Pharma_medicine::where('id', $x)->first();
                    
                    if ($bm) {
                        $billInfo["medicine"][] = $bm;
                    }
                
            }
        }
  
        $userRequestRasheta = userRequestRasheta::where('bill_user_id', $bill->id)->get();
        foreach ($userRequestRasheta as $rasheta) {
        
                $billInfo["rasheta user"][] = $rasheta;
                $db=$rasheta->id_pharma;
        }
        if ($do||$db) {
        $address = AddressPharma::where('id_pharma', $do)->orwhere('id_pharma',$db)->get();
        foreach ($address as $addr) {
            
                $billInfo["Address pharma"][] = $addr;
                $x=$addr->id_pharma;
                $ccc=Pharmacy::where('id',$x)->get();
        }
        }

        $output[] = [
            "Bill ID" => $bill->id,
            "data" => $billInfo,
            "quantety_request" => $quantety_requests,
            "info pharma "=>$ccc
        ];
    }

    return ["data" => $output];
}


////////////////

// public function ShowBillNotYetAccUserbyUser()
// {
//     $f = Auth::user();
//     $idd = $f->id;

//     $bills = BillUser::where('statebill', 'NotYetDetermined')->where('id_user',$idd)->get();
   
//     if ($bills->isEmpty()) {
//         return ["message" => "لا توجد فواتير بهذا الحالة"];
//     }

//     $output = [];

//     foreach ($bills as $bill) {
      
       
//         $billInfo = [
//             "Bill ID" => $bill->id,
//             "medicine" => [],
//             "rasheta user" => [],
//             "Address pharma" => []
//         ];
//         $requests = User_request::where('bill_user_id', $bill->id)->get();
//         $quantety_requests = [];
//         foreach ($requests as $request) {
            
//             $b = Break_user_request_medicine_ph::where('id_user_request', $request->id)->first();
//             if ($b) {
//                 $quantety_requests[] = $b->quantety;
//                 $x = $b->id_ph_medicine;
               
//                     $r = Break_pharma_medicine::where('id_ph_medicine', $x)->first();
//                     $do=$r->id_pharma;
//                     $bm = Pharma_medicine::where('id', $x)->first();
                    
//                     if ($bm) {
//                         $billInfo["medicine"][] = $bm;
//                     }
                
//             }
//         }
  
//         $userRequestRasheta = userRequestRasheta::where('bill_user_id', $bill->id)->get();
//         foreach ($userRequestRasheta as $rasheta) {
        
//                 $billInfo["rasheta user"][] = $rasheta;
            
//         }

//         $address = AddressPharma::where('id_pharma', $do)->get();

//         foreach ($address as $addr) {
            
//                 $billInfo["Address pharma"][] = $addr;
//                 $x=$addr->id_pharma;
//                 $ccc=Pharmacy::where('id',$x)->get();
            
//         }

//         $output[] = [
//             "Bill ID" => $bill->id,
//             "data" => $billInfo,
//             "quantety_request" => $quantety_requests,
//             "info pharma "=>$ccc
//         ];
//     }

//     return ["data" => $output];
// }

//
public function ShowBillNotYetAccUserbyUser()
{
    $f = Auth::user();
    $idd = $f->id;

    $bills = BillUser::where('statebill', 'NotYetDetermined')->where('id_user', $idd)->get();

    $output = [];

    foreach ($bills as $bill) {
        $billInfo = [
            "Bill ID" => $bill->id,
            "medicine" => [],
            "rasheta user" => [],
            "Address pharma" => []
        ];
        
        $requests = User_request::where('bill_user_id', $bill->id)->get();
        $quantety_requests = [];
        $do = null; // تعريف المتغير خارج الحلقة لتجنب الأخطاء
        $db = null; // تعريف المتغير كمصفوفة لتجنب الأخطاء
        $ccc = []; // تعريف المتغير كمصفوفة لتجنب الأخطاء

        foreach ($requests as $request) {
            // استرداد تفاصيل الطلبات
            $b = Break_user_request_medicine_ph::where('id_user_request', $request->id)->first();
            if ($b) {
                $quantety_requests[] = $b->quantety;
                $x = $b->id_ph_medicine;
                $r = Break_pharma_medicine::where('id_ph_medicine', $x)->first();
                if ($r) {
                    $do = $r->id_pharma;  // تحديد معرف الصيدلية
                    $bm = Pharma_medicine::where('id', $x)->first();
                    if ($bm) {
                        $billInfo["medicine"][] = $bm;
                    }
                }
            }
        }

        // جلب معلومات الراشيتات
        $userRequestRasheta = userRequestRasheta::where('bill_user_id', $bill->id)->get();
        foreach ($userRequestRasheta as $rasheta) {
            $billInfo["rasheta user"][] = $rasheta;
            if ($rasheta->id_pharma) {
                $db = $rasheta->id_pharma; // تخزين id الصيدلية من الراشيتات
            }
        }

        if ($do || $db) {
            // جلب عنوان الصيدلية باستخدام ID الصيدلية
            $address = AddressPharma::where('id_pharma', '!=', null)->where(function($query) use ($do, $db) {
                if ($do) {
                    $query->orWhere('id_pharma', $do);
                }
                if ($db) {
                    $query->orWhere('id_pharma', $db);
                }
            })->get();

            foreach ($address as $addr) {
                $billInfo["Address pharma"][] = $addr;
                $x = $addr->id_pharma;

                // جلب معلومات الصيدلية
                $pharmacy = Pharmacy::where('id', $x)->first();
                if ($pharmacy) {
                    $ccc[] = $pharmacy; // إضافة بيانات الصيدلية إلى المصفوفة
                }
            }
        }

        // تجميع المعلومات في المخرجات
        $output[] = [
            "Bill ID" => $bill->id,
            "data" => $billInfo,
            "quantety_request" => $quantety_requests,
            "info pharma" => $ccc
        ];
    }

    // التحقق من البيانات المسترجعة
    if (empty($output)) {
        return ["message" => "لا توجد فواتير بهذا الحالة"];
    }

    return ["data" => $output];
}

//////////////////////

public function addcomplaint_user(Request $request)
{

    $f = Auth::user();
   
   
    $request->validate([
        'category_user' => 'required',
        'description' => 'required',
        'his_phone' => 'required',
        'his_email' => 'required',
    ]);
    
    $data = new Complaint_user();
    $data->id_user = $f->id;
    $data->category_user = $request->category_user;
    $data->description = $request->description;
    $data->his_email = $request->his_email;
    $data->his_phone = $request->his_phone;
    $data->save();
    
    return response()->json(['message' => 'add Complaint user saved successfully'], 200);




}

public function showallcomplaint_user()
{
$c=Complaint_user::all();


return response()->json(['all_complaint_user' => $c], 200);

}
public function showcomplaint_userId($id)
{
$c=Complaint_user::where('id',$id)->get()->first();


return response()->json(['complaint_user' => $c], 200);

}



 /////////
    
 public function deletecomplaint_userId($id)
 {
 $d=Complaint_user::where('id',$id)->get()->first();
 $d->delete();
 return response()->json(['message' => 'Complaint user delete successfully'], 200);
 }
//..............................................................
public function updatecomplaint_userId(Request $request,$id)
{    $c = Complaint_user::find($id);

    if(empty($c)) {
        return response()->json([
            'message' => ' not found'
        ], 404);
    }

     $cc = Complaint_user::where('id', $id)->update($request->all());

    return response()->json(['data' => $cc, 'message' => "updated", 200]);
}

public function showallMyuserComplaint()
{
$user=Auth::user();
$userid=$user->id;
    $cc = Complaint_user::where('id_user',$userid)->get();

    return response()->json(['data' => $cc]);
 
}

}