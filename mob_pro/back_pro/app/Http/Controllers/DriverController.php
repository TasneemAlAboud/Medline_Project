<?php

namespace App\Http\Controllers;



use Illuminate\Http\Request;
use App\Models\User;
use App\Models\AddressUser;
use Illuminate\Support\Facades\Hash;
use App\Http\Controllers\FileController as FileController;
use App\Models\Address;
use App\Models\Pharmacy;
use App\Models\Warehouse;
use App\Models\Complaint_driver;
use App\Models\Break_user_request_medicine_ph;
use App\Models\Pharma_medicine;
use App\Models\userRequestRasheta;
use App\Models\User_request;
use App\Models\PIN;
use App\Models\AddressPharma;
use App\Models\Bill_driver;
use App\Models\Break_pharma_medicine;
use Illuminate\Support\Facades\Auth;

use App\Models\Driver;
use App\Models\AddressDriver;
use App\Models\BillUser;
use Laravel\Sanctum\HasApiTokens;
use Illuminate\Foundation\Auth\User as Authenticatable;

class DriverController extends FileController
{


///////
////////////
/////////////////
/////////////////////
public function AccpectBillDriver()
{
$g=Auth::user();
$gg=$g->id;




}
















    public function updateDriverimage(Request $request)
    {
        $in = Auth::user();
        $in1 = $in->id;
        $input = Driver::find($in1); // Use find() instead of get()
    
        if ($input) {
            $cv = $request->file('image');
            $cvName = $cv->getClientOriginalName();
            $cvPath = $cv->storeAs('public/uploads', $cvName);
    
            $input->image = $cvPath;
    
            $input->update(); // Use save() instead of update()
    
            return response()->json(['message' => 'Driver updated successfully'], 200);
        }
    
        return response()->json(['message' => 'Driver not found'], 401);
    }

public function addAddressDriver(Request $request)
{
    $f = Auth::user();
    $ff = $f->id;
    
    $request->validate([
        'Governorate_name' => 'required',
        'Area_name' => 'required',
        'street_name' => 'required',
    ]);
    
    $data = new AddressDriver();
    $data->id_driver = $ff;
    $data->street_name = $request->street_name;
    $data->Area_name = $request->Area_name;
    $data->Governorate_name = $request->Governorate_name;
    $data->save();
    return response()->json(['message' => 'address user saved successfully'], 200);
}
/////////

public function deleteAddressDriver($id)
{
$d=AddressDriver::where('id',$id)->get()->first();
$d->delete();
return response()->json(['message' => 'address user delete successfully'], 200);
}
//////////
public function updateAddressDriver(Request $request,$id)
{ $address = AddressDriver::where('id', $id)->update($request->all());

    return response()->json(['data' => $address, 'message' => "updated", 200]);
}




    public function ShowDriverProfile()
    {
      $id1=Auth::user();
      $id=$id1->id;
       $data = Driver::where('id',$id)->get()->first();
       return  response()->json($data,200);


    }
   
//////////////////////////



public function requestJoinDriver(Request $request)
    {
        $data = $request->validate([
            'DrName' => 'required',
            'email' => 'required',
            'DrPhone' => 'required|string|regex:/^09[0-9]{8}$/',           
            'password' => 'required',
            'cv' => 'required',
            'transport' => 'required',
            'image'=>'required',
            'Governorate_name' => 'required',
            'Area_name' => 'required',
            'street_name' => 'required',
        ]);

        if (!$data) {
            return response()->json([
                'message' =>
                ' errort'
            ], 401);

        }

        $input = Driver::where('email', $request->email)->first();

        if ($input) {
            return response()->json(['message' => 'There is a similar email, please use a new email'], 500);
        }

       // $photo = $this->saveFile($request, 'cv', public_path('public/uploads'));
    
       else{
       $cv = $request->file('cv');
       $cvName = $cv->getClientOriginalName();
       $cvPath = $cv->storeAs('public/uploads', $cvName);

       $cv1 = $request->file('image');
       $cvName1 = $cv1->getClientOriginalName();
       $cvPath1 = $cv1->storeAs('public/uploads', $cvName1);


        $driver = Driver::create([
           
            'DrName' => $request->DrName,
            'DrPhone' => $request->DrPhone,
            'transport' => $request->transport,
            'cv' => $cvPath,
            'image'=>$cvPath1,
            'email' => $request->email,
            'password' => Hash::make($request->password)
        ]);
        $driverd=$driver->id;
        $data = new AddressDriver();
        $data->id_driver = $driverd;
        $data->street_name = $request->street_name;
        $data->Area_name = $request->Area_name;
        $data->Governorate_name = $request->Governorate_name;
        $data->save();
        
        return response()->json(['message' => 'Driver saved successfully'], 200);

    }
    }




//.........................................................................................
public function loginDriver(Request $request)
{
    $fields = $request->validate([
        'email' => 'required|string',
        'password' => 'required|string'
    ]);

    $driver = Driver::where('email', $fields['email'])->first();

    if (!$driver || !Hash::check($fields['password'], $driver->password)) {
        return response()->json([
            'message' => 'Invalid email or password'
        ], 401);
    }

    if ($driver->state !== 'accept') {
        return response()->json([
            'message' => 'Login not allowed for the provided state'
        ], 401);
    }

    $token = $driver->createToken('driver-token')->plainTextToken;

    $response = [
        'driver' => $driver,
        'token' => $token
    ];

    return response()->json($response, 200);
}










public function showAllAcceptrequestfromdriver(Request $request)
{
    // استعلام لجلب جميع الفواتير التي تم قبولها
    $reqs = Bill_driver::where('state_bill', 'accept')->get();

    // إذا لم يكن هناك فواتير، ارجع رسالة
    if ($reqs->isEmpty()) {
        return ["message" => "لا توجد فواتير بهذا الحالة"];
    }

    $output = [];

    // حلقة على كل طلب
    foreach ($reqs as $req) {
        $ff = $req->id_bill_user;
        $billInfo = [
            "Bill ID" => $req->id,
            "medicine" => [],
            "rasheta user" => [],
            "Address pharma" => []
        ];

        // استعلام للحصول على الطلبات المرتبطة بالفاتورة
        $requests = User_request::where('bill_user_id', $ff)->get();
        $quantety_requests = [];
        $do = null; // تهيئة المتغير $do
        $db = null; // تهيئة المتغير $db

        // حلقة على الطلبات
        foreach ($requests as $request) {
            $b = Break_user_request_medicine_ph::where('id_user_request', $request->id)->first();
            if ($b) {
                $quantety_requests[] = $b->quantety;
                $x = $b->id_ph_medicine;

                $r = Break_pharma_medicine::where('id_ph_medicine', $x)->first();
                if ($r) {
                    $do = $r->id_pharma; // تعيين القيمة لـ $do إذا تم العثور على $r
                }

                $bm = Pharma_medicine::where('id', $x)->first();
                if ($bm) {
                    $billInfo["medicine"][] = $bm;
                }
            }
        }

        // استعلام للحصول على وصفات المستخدم
        $userRequestRasheta = userRequestRasheta::where('bill_user_id', $ff)->get();
        foreach ($userRequestRasheta as $rasheta) {
            $billInfo["rasheta user"][] = $rasheta;
            $db = $rasheta->id_pharma; // تحديث المتغير db
        }

        // استعلام للحصول على العناوين إذا كان أحد المتغيرين محددًا
        if ($do || $db) {
            $address = AddressPharma::where('id_pharma', $do ?? $db)->get(); // استخدام القيمة المتاحة
            foreach ($address as $addr) {
                $billInfo["Address pharma"][] = $addr;
                $x = $addr->id_pharma;
                // الحصول على معلومات الصيدلية
                $ccc[] = Pharmacy::where('id', $x)->get()->toArray(); // تحويل إلى مصفوفة
            }
        } else {
            $ccc = []; // ضمان تعريف المتغير في حالة عدم تعيين $do و$db
        }

        // إضافة المعلومات إلى المخرجات
        $output[] = [
            "Bill ID" => $ff,
            "data" => $billInfo,
            "quantety_request" => $quantety_requests,
            "info pharma " => isset($ccc) ? array_merge(...$ccc) : [] // دمج النتائج إذا كانت موجودة
        ];
    }

    return ["data" => $output];
}

 public function ShowBillNotYetAcceptByDriver()
{
    $bills = BillUser::where('statebill', 'accept')->get();
    
    if ($bills->isEmpty()) {
        return ["message" => "لا توجد فواتير بهذا الحالة"];
    }

    $output = [];

    foreach ($bills as $bill) {
        // Check for relationship with Bill_driver table
        $billDriver = Bill_driver::where('id_bill_user', $bill->id)->first();
        
        if ($billDriver) {
            // If relationship found, skip to the next bill
            continue;
        }

        $billInfo = [
            "Bill ID" => $bill->id,
            "medicine" => [],
            "rasheta user" => [],
            "Address user" => [],
            "Address pharma" => []
        ];

        $requests = User_request::where('bill_user_id', $bill->id)->get();
        $quantety_requests = [];
        
        // Initialize $do and $dd1
        $do = null;
        $dd1 = null;

        foreach ($requests as $request) {
            $b = Break_user_request_medicine_ph::where('id_user_request', $request->id)->first();
            if ($b) {
                $quantety_requests[] = $b->quantety;
                $x = $b->id_ph_medicine;
                $r = Break_pharma_medicine::where('id_ph_medicine', $x)->first();
                
                if ($r) {
                    $do = $r->id_pharma; // Initialize $do here
                    $bm = Pharma_medicine::where('id', $x)->first();
                    if ($bm) {
                        $billInfo["medicine"][] = $bm;
                    }
                }
            }
        }

        // Get user request rasheta
        $userRequestRasheta = userRequestRasheta::where('bill_user_id', $bill->id)->get();
        
        foreach ($userRequestRasheta as $rasheta) {
            $billInfo["rasheta user"][] = $rasheta;
            // Store last id_pharma
            if (!$dd1) {
                $dd1 = $rasheta->id_pharma; 
            }
        }

        // Initialize variables for addresses and user info
        $ccc = []; // For Address pharma
        $user1 = null; // Initialize user1
        $AdressUser = null; // Initialize AdressUser

        // Get pharmacy addresses
        if ($do || $dd1) {
            $address = AddressPharma::where('id_pharma', $do)
                ->orWhere('id_pharma', $dd1)
                ->get();
                
            foreach ($address as $addr) {
                $billInfo["Address pharma"][] = $addr;
                $x = $addr->id_pharma;
                $pharmacyData = Pharmacy::where('id', $x)->first(); // Use first() instead of get()
                
                if ($pharmacyData) {
                    $ccc[] = $pharmacyData; // Store pharmacy data
                }
            }
        }

        // Get user addresses
        $address1 = Address::where('id_bill_user', $bill->id)->get();
        foreach ($address1 as $addr1) {
            $billInfo["Address user"][] = $addr1;
            $e = BillUser::where('id', $addr1->id_bill_user)->first(); 
            
            if ($e) { 
                $ttt = $e->id_user;
                $user1 = User::where('id', $ttt)->first(); 
                
                if ($user1) { 
                    $AdressUser = AddressUser::where('id_user', $user1->id)->first(); 
                }
            }
        }

        // Prepare output for the current bill
        $output[] = [
            "Bill ID" => $bill->id,
            "data" => $billInfo,
            "quantety_request" => $quantety_requests,
            "info user" => $user1,
            "info Adderss user realy" => $AdressUser,
            "info pharma" => $ccc
        ];
    }

    return ["data" => $output];
}


// //////////////////////////////
// public function ShowBillNotYetAcceptByDriver()
// {
    
    
//     $bills = BillUser::where('statebill', 'accept')->get();
   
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
//         $quantity_requests = [];

//         foreach ($requests as $request) {
//             $b = Break_user_request_medicine_ph::where('id_user_request', $request->id)->first();

//             if ($b) {
//                 $quantity_requests[] = $b->quantety;
//                 $x = $b->id_ph_medicine;

//                 $r = Break_pharma_medicine::where('id_ph_medicine', $x)->first();
//                 $do = $r->id_pharma;
//                 $bm = Pharma_medicine::where('id', $x)->first();

//                 if ($bm) {
//                     $billInfo["medicine"][] = $bm;
//                 }
//             }
//         }

//         $userRequestRasheta = userRequestRasheta::where('bill_user_id', $bill->id)->get();

//         foreach ($userRequestRasheta as $rasheta) {
//             $billInfo["rasheta user"][] = $rasheta;
//         }

//         $address = AddressPharma::where('id_pharma', $do)->get();

//         foreach ($address as $addr) {
//             $billInfo["Address pharma"][] = $addr;
//             $x = $addr->id_pharma;
//             $ccc = Pharmacy::where('id', $x)->get();
//         }

//         $billDriver = Bill_driver::where('id_bill_user', $bill->id)->where('id', '!=', $bill->id)->first();

//         if ($billDriver) {
//             continue;
//         }

//         $output[] = [
//             "Bill ID" => $bill->id,
//             "data" => $billInfo,
//             "quantity_request" => $quantity_requests,
//             "info pharma " => $ccc
//         ];
//     }

//     return ["data" => $output];
// }




////////////////////////////////
public function ShowAcceptDriverbyDriver()
{
    $user = Auth::user();
    $driverId = $user->id;
    $bills = Bill_driver::where('state_bill', 'accept')
        ->where('id_driver', $driverId)
        ->get();
    $output = [];

    foreach ($bills as $billDriver) {
        $billId = $billDriver->id_bill_user;
        $billUser = BillUser::find($billId);

        if ($billUser) {
            $billInfo = [
                "Bill ID" => $billUser->id,
                "medicine" => [],
                "rasheta user" => [],
                "Address pharma" => [],
                "Address bill" => []
            ];

            $requests = User_request::where('bill_user_id', $billUser->id)->get();
            $quantitiesRequests = [];

            foreach ($requests as $request) {
                $breakUserRequest = Break_user_request_medicine_ph::where('id_user_request', $request->id)->first();
                
                if ($breakUserRequest) {
                    $quantitiesRequests[] = $breakUserRequest->quantety;

                    $medicineId = $breakUserRequest->id_ph_medicine;
                    $pharmacyMedicine = Pharma_medicine::find($medicineId);
                    
                    if ($pharmacyMedicine) {
                        $billInfo["medicine"][] = $pharmacyMedicine;
                        $pharmacyId = Break_pharma_medicine::where('id_ph_medicine', $medicineId)->value('id_pharma');

                        $addressPharmacy = AddressPharma::where('id_pharma', $pharmacyId)->get();
                        foreach ($addressPharmacy as $addr) {
                            $billInfo["Address pharma"][] = $addr;
                        }
                    }
                }
            }

            $userRequestRasheta = userRequestRasheta::where('bill_user_id', $billUser->id)->get();
            foreach ($userRequestRasheta as $rasheta) {
                $billInfo["rasheta user"][] = $rasheta;
            }

            $addressBill = Address::where('id_bill_user', $billId)->get();
            foreach ($addressBill as $addrBill) {
                $billInfo["Address bill"][] = $addrBill;
            }

            $userDetails = User::find($billUser->id_user);

            $output[] = [
                "Bill ID" => $billUser->id,
                "data" => $billInfo,
                "quantety_request" => $quantitiesRequests,
                "info user" => $userDetails
            ];
        }
    }

    if (empty($output)) {
        return ["message" => "لا توجد فواتير بهذا الحالة"];
    }

    return ["data" => $output];
}















//...........................................................................................
public function Acceptrequestuser_driver($id)
{

    $pharma_request = Bill_driver::find($id);

    if (!$pharma_request) {
        return response()->json(['error' => 'pharma not found'], 404);
    }

    $pharma_request->update([
        'state_bill_driver' => 'accept',
    ]);

    return response()->json([
        'message' => 'Bill driver  accept successfully',
        'info office' => $pharma_request
    ], 200);

}

///////////////////
//////////////////////////////
public function AcceptBillUserByDriver($id)
{
    $s = auth()->user();
    $driverId = $s->id; // Assuming the driver ID is stored in the 'id' column
    $state = 'accept';
    
    $billDriver = Bill_driver::create([
        'state_bill' => $state,
        'id_bill_user' => $id,
        'id_driver' => $driverId,
    ]);

    $pin = Pin::create([
        'PIN' => random_int(0, 10000),
        'id_billDriver' => $billDriver->id, // Use the correct column name and get the id of the created bill driver
    ]);
    
    return response()->json(['message' => 'Driver accepted bill user successfully'], 200);
}


public function showPin($id)
{

    $Pp=PIN::where('id_billDriver',$id)->get()->first();
    $d=$Pp->PIN;
    return response()->json(["message"=>$d],200);
}



////////////////////
/////////////////////////////////////////////////////////////////////////////

//////////////////////

public function addcomplaint_driver(Request $request)
{

    $f = Auth::user();
   
   
    $request->validate([
        'category_user' => 'required',
        'description' => 'required',
        'his_phone' => 'required',
        'his_email' => 'required',
    ]);
    
    $data = new Complaint_driver();
    $data->id_driver = $f->id;
    $data->category_user = $request->category_user;
    $data->description = $request->description;
    $data->his_email = $request->his_email;
    $data->his_phone = $request->his_phone;
    $data->save();
    
    return response()->json(['message' => 'add Complaint driver saved successfully'], 200);

}

public function showallcomplaint_driver()
{
$c=Complaint_driver::all();


return response()->json(['all_complaint_driver' => $c], 200);

}
public function showcomplaint_driverId($id)
{
$c=Complaint_driver::where('id',$id)->get()->first();


return response()->json(['complaint_driver' => $c], 200);

}




 /////////
    
 public function deletecomplaint_driverId($id)
 {
 $d=Complaint_driver::where('id',$id)->get()->first();
 $d->delete();
 return response()->json(['message' => 'Complaint driver delete successfully'], 200);
 }
//..............................................................
public function updatecomplaint_driverId(Request $request,$id)
{    $c = Complaint_driver::find($id);

    if(empty($c)) {
        return response()->json([
            'message' => ' not found'
        ], 404);
    }

     $cc = Complaint_driver::where('id', $id)->update($request->all());

    return response()->json(['data' => $cc, 'message' => "updated", 200]);
}



public function showallMydriverComplaint()
{
$user=Auth::user();
$userid=$user->id;
    $cc = Complaint_driver::where('id_driver',$userid)->get();

    return response()->json(['data' => $cc]);
 
}



}