<?php

namespace App\Http\Controllers;
use Carbon\Carbon;
use Illuminate\Http\Request;
use App\Models\AddressUser;
use App\Models\AddressWarehouse;
use App\Models\Pharmacy;
use App\Models\Break_warehouse_medicine;
use App\Models\Break_ph_request_medicine;
use App\Models\Warehouse_medicine;
use App\Models\Break_pharma_medicine;
use App\Models\Pharma_request;
use App\Models\Bill_pharma;
use App\Models\Bill_driver;
use App\Models\AddressPharma;
use App\Models\BillUser;
use App\Models\userRequestRasheta;
use App\Models\Complaint_pharma;
use App\Models\Break_user_request_medicine_ph;
use App\Models\Pharma_medicine;
use App\Models\User_request;
use App\Models\Pin;
use App\Models\Address;
use App\Models\Driver;
use App\Models\Warehouse;
use Illuminate\Support\Facades\Hash;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Facades\DB;
use App\Http\Controllers\FileController as FileController;

use function PHPSTORM_META\map;

class PharmaController extends FileController
{



/*
    public function ShowBillnotAccepectbyPharmaforUser()
    {
        $bills = BillUser::where('statebill', 'disallow')->get();
    
        if ($bills->isEmpty()) {
            echo "لا توجد فواتير بهذا الحالة";
            return;
        }
    
        $processedData = [];
    
        foreach ($bills as $bill) {
            $requests = User_request::where('id_bill_user', $bill->id)->get();
    
            $billData = [];
    
            foreach ($requests as $request) {
    
                $billData[] = $request;
            }
    
            $processedData[$bill->id] = $billData;
        }
    
    



        foreach ($processedData as $billId => $billData) {
            echo "\n Bill ID: $billId\n";
            echo"medicine";
            foreach ($billData as $request) {
                //echo "Request ID: " . $request->id . "\n";
    
              
                $b = Break_user_request_medicine_ph::where('id_user_request', $request->id)->get()->first();
    
                if ($b) {
                    $x = $b->id_ph_medicine;
                    $bm = Pharma_medicine::where('id', $x)->get()->first();
                    echo "$bm\n";
                    $bmm = AddressUser::where('id_user', $bill->id_user)->get()->first();
    
                    
                }  
            }
            echo "Address Pharmacy";
            echo "$bmm";
            
        }
        
    }
*/



    //////////////



    public function updatepharmaimage(Request $request)
    {
        $in = Auth::user();
        $in1 = $in->id;
        $input = Pharmacy::find($in1); // Use find() instead of get()
    
        if ($input) {
            $cv = $request->file('image');
            $cvName = $cv->getClientOriginalName();
            $cvPath = $cv->storeAs('public/uploads', $cvName);
    
            $input->image = $cvPath;
    
            $input->update(); // Use save() instead of update()
    
            return response()->json(['message' => 'pharma updated successfully'], 200);
        }
    
        return response()->json(['message' => 'pharma not found'], 401);
    }
        
    
    

///////////
/////////
///////////
/////////////////////////////

public function addrequestuser(Request $request)
{
    $userid = Auth::user();
    $userid1 = $userid->id;

    $request->validate([
        'quantety' => 'required',
        'id_ph_medicine' => 'required',
        'bill_user_id'=>'required',
    ]);
    
    // إنشاء طلب المستخدم باستخدام النموذج User_request
    $userRequest = new User_request();
    $userRequest->id_user = $userid1;
    $userRequest->bill_user_id=$request->bill_user_id;
    
    $userRequest->save();
    // الحصول على الرقم التسلسلي الفريد لطلب المستخدم
    $userRequestId = $userRequest->id;

    // إنشاء سجل للعلاقة بين طلب المستخدم والدواء بالصيدلية
    $data = new Break_user_request_medicine_ph();
    $data->quantety = $request->quantety;
    $data->id_ph_medicine = $request->id_ph_medicine;
    $data->id_user_request = $userRequestId;
    
    $data->save();

    return response()->json(['message' => 'request user sent successfully'], 200);
}




///////////
/////////
///////////
/////////////////////////////

public function addrequestuserrasheta(Request $request,$id)
{
    $userid = Auth::user();
    $userid1 = $userid->id;

    $request->validate([
        'image_rasheta' => 'required',
        'bill_user_id'=>'required',
        
    ]);
    
    $image1 = $request->file('image_rasheta');
    $cvName1 = $image1->getClientOriginalName();
    $cvPath1 = $image1->storeAs('public/uploads', $cvName1);

    // إنشاء سجل للعلاقة بين طلب المستخدم والدواء بالصيدلية
    $data = new userRequestRasheta();
    $data->image_rasheta = $cvPath1;
    $data->bill_user_id=$request->bill_user_id;
    $data->id_user=$userid1;
    $data->id_pharma=$id;
    $data->save();

    return response()->json(['message' => 'request user sent successfully'], 200);
}




public function addAddressBillUser(Request $request,$id)
{
    
    
    $request->validate([
        'Governorate_name' => 'required',
        'Area_name' => 'required',
        'street_name' => 'required',
    ]);
    
    $data = new Address();
    $data->id_bill_user = $id;
    $data->street_name = $request->street_name;
    $data->Area_name = $request->Area_name;
    $data->Governorate_name = $request->Governorate_name;
    $data->save();
    return response()->json(['message' => 'address user  bill request saved successfully'], 200);
}







    public function addAddressPharma(Request $request)
    {
        $f = Auth::user();
        $ff = $f->id;
        
        $request->validate([
            'Governorate_name' => 'required',
            'Area_name' => 'required',
            'street_name' => 'required',
        ]);
        
        $data = new AddressPharma();
        $data->id_pharma = $ff;
        $data->street_name = $request->street_name;
        $data->Area_name = $request->Area_name;
        $data->Governorate_name = $request->Governorate_name;
        $data->save();
        return response()->json(['message' => 'address user saved successfully'], 200);
    }
    /////////
    
    public function deleteAddressPharma($id)
    {
    $d=AddressPharma::where('id',$id)->get()->first();
    $d->delete();
    return response()->json(['message' => 'address user delete successfully'], 200);
    }
    //////////
    public function updateAddressPharma(Request $request,$id)
    { $address = AddressPharma::where('id', $id)->update($request->all());
    
        return response()->json(['data' => $address, 'message' => "updated", 200]);
    }
    //....


    public function ShowBillnotAccepectbyWarehouse()
{
    
    $t=Auth::user();
    $tt=$t->id;
    $bills = Bill_pharma::where('state_bill', 'disallow')->get();

    if ($bills->isEmpty()) {
        echo "لا توجد فواتير بهذا الحالة";
        return;
    }

    $processedData = [];

    foreach ($bills as $bill) {
        $requests = Pharma_request::where('id_bill_pharma', $bill->id)->get();

        $billData = [];
        $quantety_requests=[];
        foreach ($requests as $request) {
            $b = Break_ph_request_medicine::where('id_request_ph', $request->id)->get()->first();

            if ($b) {
                
                $x = $b->id_waMedicin;
                $dd=Break_warehouse_medicine::where('id_medicine_wa',$x)->get()->first();
                $d=$dd->id_warehouse;
                if($tt==$d){
                $bm = Warehouse_medicine::where('id', $x)->get()->first();
                $billData[] = $bm;
                $quantety_requests[]=$b->quantety;
                }
        }
        }
        if($tt==$d){
        $bmm = AddressPharma::where('id_pharma', $bill->id_pharma)->get()->first();
        $processedData[$bill->id] = ['medicines' => $billData,'quantety_request'=>$quantety_requests, 'address' => $bmm];
    }}

    echo json_encode($processedData);
}
    ///////////
    public function ShowBillNotYetDeterminedbyWarehouse()
    {
        $t=Auth::user();
        $tt=$t->id;
        $bills = Bill_pharma::where('state_bill', 'NotYetDetermined')->get();
    
        if ($bills->isEmpty()) {
            echo "لا توجد فواتير بهذا الحالة";
            return;
        }
    
        $processedData = [];
    
        foreach ($bills as $bill) {
            $requests = Pharma_request::where('id_bill_pharma', $bill->id)->get();
          
            $billData = [];
            $quantety_requests=[];
            foreach ($requests as $request) {
                $f=$request->id_pharma;
                
                $b = Break_ph_request_medicine::where('id_request_ph', $request->id)->get()->first();
    
                if ($b) {
                  
                    $x = $b->id_waMedicin;
                    $dd=Break_warehouse_medicine::where('id_medicine_wa',$x)->get()->first();
                    $d=$dd->id_warehouse;
                    if($d==$tt){
                    $bm = Warehouse_medicine::where('id', $x)->get()->first();
                    $billData[] = $bm;
                    $quantety_requests[]=$b->quantety;
                    }}
            
            if($d==$tt){
            
                 
                $bmm = AddressPharma::where('id_pharma', $f)->get()->first();
                $processedData[$bill->id] = ['medicines' => $billData, 'quantety_request'=>$quantety_requests,'address' => $bmm];
         
            }}}
    
        echo json_encode($processedData);
    }
    
    public function ShowBillAccepectbyWarehouse()
    {
        $t = Auth::user();
        $tt = $t->id;
    
        $bills = Bill_pharma::where('state_bill', 'accept')->get();
    
        if ($bills->isEmpty()) {
            echo "لا توجد فواتير بهذا الحالة";
            return;
        }
    
        $processedData = [];
    
        foreach ($bills as $bill) {
            $requests = Pharma_request::where('id_bill_pharma', $bill->id)->get();
    
            $billData = [];
            $quantety_requests = [];
            foreach ($requests as $request) {
                $b = Break_ph_request_medicine::where('id_request_ph', $request->id)->get()->first();
                $e = $b->quantety;
                if ($b) {
                    $x = $b->id_waMedicin;
                    $dd = Break_warehouse_medicine::where('id_medicine_wa', $x)->get()->first();
                    $d = $dd->id_warehouse;
                    if ($tt == $d) {
                        $bm = Warehouse_medicine::where('id', $x)->get()->first();
                        $billData[] = $bm;
                        $quantety_requests[] = $b->quantety;
                    }
                }
                $bmm = AddressPharma::where('id_pharma', $bill->id_pharma)->get()->first();
                $processedData[$bill->id] = ['medicines' => $billData, 'quantety_request' => $quantety_requests, 'address' => $bmm];
            }
        }
    
        echo json_encode($processedData);
    }
    //////////////////////


    public function ShowBillNotYetpharmabypharma()
{
    $t=Auth::user();
    $tt=$t->id;
    $bills = Bill_pharma::where('state_bill', 'NotYetDetermined')->get();

    if ($bills->isEmpty()) {
        echo "لا توجد فواتير بهذا الحالة";
        return;
    }

    $processedData = [];

    foreach ($bills as $bill) {
        $requests = Pharma_request::where('id_bill_pharma', $bill->id)->get();
      
        $billData = [];
        $quantety_requests=[];
        foreach ($requests as $request) {
            $f=$request->id_pharma;
            
            $b = Break_ph_request_medicine::where('id_request_ph', $request->id)->get()->first();

            if ($b) {
              
                $x = $b->id_waMedicin;
                $dd=Break_warehouse_medicine::where('id_medicine_wa',$x)->get()->first();
                $d=$dd->id_warehouse;
                if($f==$tt){
                $bm = Warehouse_medicine::where('id', $x)->get()->first();
                $billData[] = $bm;
                $quantety_requests[]=$b->quantety;
                }}
        
        if($f==$tt){
        
             
            $bmm = AddressWarehouse::where('id_warehouse', $d)->get()->first();
            $processedData[$bill->id] = ['medicines' => $billData, 'quantety_request'=>$quantety_requests,'address' => $bmm];
     
        }}}

    echo json_encode($processedData);
}

/////////



public function ShowBillacceptpharmabypharma()
{
    $t=Auth::user();
    $tt=$t->id;
    $bills = Bill_pharma::where('state_bill', 'accept')->get();

    if ($bills->isEmpty()) {
        echo "لا توجد فواتير بهذا الحالة";
        return;
    }

    $processedData = [];

    foreach ($bills as $bill) {
        $requests = Pharma_request::where('id_bill_pharma', $bill->id)->get();
      
        $billData = [];
        $quantety_requests=[];
        foreach ($requests as $request) {
            $f=$request->id_pharma;
            
            $b = Break_ph_request_medicine::where('id_request_ph', $request->id)->get()->first();
           
            
            if ($b) {
              
                $x = $b->id_waMedicin;
                $dd=Break_warehouse_medicine::where('id_medicine_wa',$x)->get()->first();
                $d=$dd->id_warehouse;
                
                if($f==$tt){
                $bm = Warehouse_medicine::where('id', $x)->get()->first();
                $billData[] = $bm;
                $quantety_requests[]=$b->quantety;
                
                }}
        }
     
        if($f==$tt){
            
        $bmm = AddressWarehouse::where('id_warehouse', $d)->get()->first();
        $processedData[$bill->id] = ['medicines' => $billData, 'quantety_request'=>$quantety_requests,'address' => $bmm];
    }}
    
      
   

    echo json_encode($processedData);
}

//////////////////

public function ShowBilldisallowpharmabypharma()
{
    $t=Auth::user();
    $tt=$t->id;
    $bills = Bill_pharma::where('state_bill', 'disallow')->get();

    if ($bills->isEmpty()) {
        echo "لا توجد فواتير بهذا الحالة";
        return;
    }

    $processedData = [];

    foreach ($bills as $bill) {
        $requests = Pharma_request::where('id_bill_pharma', $bill->id)->get();
      
        $billData = [];
        $quantety_requests=[];
        foreach ($requests as $request) {
            $f=$request->id_pharma;
            
            $b = Break_ph_request_medicine::where('id_request_ph', $request->id)->get()->first();

            if ($b) {
              
                $x = $b->id_waMedicin;
                $dd=Break_warehouse_medicine::where('id_medicine_wa',$x)->get()->first();
                $d=$dd->id_warehouse;
                if($f==$tt){
                $bm = Warehouse_medicine::where('id', $x)->get()->first();
                $billData[] = $bm;
                $quantety_requests[]=$b->quantety;
                }}
        }
        if($f==$tt){
        
             
            $bmm = AddressWarehouse::where('id_warehouse', $d)->get()->first();
            $processedData[$bill->id] = ['medicines' => $billData, 'quantety_request'=>$quantety_requests,'address' => $bmm];
     
        }}

    echo json_encode($processedData);
}



    ///////////////////


 public function requestJoinPharma(Request $request)
    {
        $data = $request->validate([
            'PhName' => 'required|string',
            'email' => 'required|email|max:191|unique:users,email',
            'password' => 'required',
            'PhPhone' => 'required|string|regex:/^09[0-9]{8}$/',
            'certificate' => 'required',
            'license' => 'required',
            'image'=>'required',
            'Governorate_name' => 'required',
            'Area_name' => 'required',
            'street_name' => 'required',
        ]);

        if (!$data) {
            return response()->json([
                'message' =>
                ' error'
            ], 200);

        }
  else{
        $input = Pharmacy::where('email', $request->email)->first();

        if ($input) {
            return response()->json(['message' => 'There is a similar email, please use a new email'], 500);
        }
        $cv = $request->file('license');
        $cvName = $cv->getClientOriginalName();
        $cvPath = $cv->storeAs('public/uploads', $cvName);
    
        $cv2 = $request->file('certificate');
        $cvName2 = $cv2->getClientOriginalName();
        $cvPath2 = $cv2->storeAs('public/uploads', $cvName2);


        
        $cv3 = $request->file('image');
        $cvName3 = $cv3->getClientOriginalName();
        $cvPath3 = $cv3->storeAs('public/uploads', $cvName3);

$pharmacy = Pharmacy::create([

            'PhName' => $request->PhName,
            'PhPhone' => $request->PhPhone,
            'license' => $cvPath,
            'certificate' => $cvPath2,
            'image'=>$cvPath3,
            'email' => $request->email,
            'password' => Hash::make($request->password),
            'state' => 'NotYetDetermined',
            'state2' => 'NotYetDetermined',
            'state3' => 'NotYetDetermined'
        ]);
        $d=$pharmacy->id;
        $data = new AddressPharma();
        $data->id_pharma = $d;
        $data->street_name = $request->street_name;
        $data->Area_name = $request->Area_name;
        $data->Governorate_name = $request->Governorate_name;
        $data->save();
        
        return response()->json(['message' => 'pharmacy saved successfully'], 200);

    }
    }
//...............................................................................................
public function create_bill_pharma()
{
    $pharma = Auth::user();
    $e = $pharma->id;
    
    $break1 = Bill_pharma::create([
        'id_pharma' => $e,
       
    ]);
   
return response()->json(['message' => ' create bill pharma successfully','id_bill'=>$break1->id], 200);

}

////////////////////////////

public function create_bill_user_pharma()
{
    $user= Auth::user();
    $e = $user->id;
    
    $break1 = BillUser::create([
        'id_user' => $e,
       
    ]);
   
return response()->json(['message' => ' create bill user for pharma successfully',$break1->id], 200);

}

//.................................................................................................
public function create_bill_user(Request $request)
{
    $pharma = Auth::user();
    $e = $pharma->id;
    
    // التحقق من صحة قيمة id_driver
    $driver = Driver::find($e);
    if (!$driver) {
        return response()->json(['message' => 'Invalid driver'], 400);
    }
    
    $break1 = Bill_driver::create([
        'id_driver' => $e,
        'id_user_request' => $request->id_user_request,
    ]);
   
    $pin = rand(100, 999); 
    
    $pinEntry = Pin::create([
        'id_billDriver' => $break1->id,
        'PIN' => $pin,
    ]);

    return response()->json(['message' => 'Create bill user successfully', 'pin' => $pin], 200);
}
//.....................................................................................................


public function request_medicine(Request $request)
{
    $pharma = Auth::user();
    $e = $pharma->id;

    $data = $request->validate([
        'id_waMedicin' => 'required',
        'quantety' => 'required',
        'id_warehouse' => 'required',
        'id_bill_pharma' => 'required',
    ]);

    $break1 = Pharma_request::create([
        'id_pharma' => $e,
        'id_bill_pharma' => $request->id_bill_pharma,
    ]);
    $b = $break1->id;

    $break = Break_ph_request_medicine::create([
        'id_waMedicin' => $request->id_waMedicin,
        'id_request_ph' => $b,
        'quantety' => $request->quantety,
    ]);

  

    $c = 0;
    $d = Warehouse_medicine::where('id', $request->id_waMedicin)->value('quantety');

    $f = $d; // تعديل هنا لاستخدام القيمة الكاملة دون تنقيص

    $break = Warehouse_medicine::where('id', $request->id_waMedicin)->update([
        'quantety' => $f,
    ]);

    return response()->json(['message' => 'Request medicine successfully'], 200);
}
public function AcceptrequestPharma($id)
{
    $bill = Bill_pharma::findOrFail($id);
    $bill->update([
        'state_bill' => 'accept',
    ]);

    $pharmaRequests = Pharma_request::where('id_bill_pharma', $id)->get();

    foreach ($pharmaRequests as $pharmaRequest) {
        $pharmaRequestMedicine = Break_ph_request_medicine::where('id_request_ph', $pharmaRequest->id)->first();
        $f = $pharmaRequestMedicine->id_waMedicin;

        $warehouseMedicine = Warehouse_medicine::find($f);

        if ($warehouseMedicine->quantety >= $pharmaRequestMedicine->quantety) {
            $warehouseMedicine->quantety -= $pharmaRequestMedicine->quantety;
            $warehouseMedicine->save();
        } else {
            return response()->json(['message' => 'Request not accepted, pharmacy bill not completed successfully'], 200);
        }
    }

    return response()->json(['message' => 'Request accepted, pharmacy bill completed successfully'], 200);
}


    





////////price
public function calculationPrice($id){
    $cc=0;
    $pharmaRequests = Pharma_request::where('id_bill_pharma', $id)->get();
    
    foreach($pharmaRequests as $request){
        $r=$request->id;
        $break =Break_ph_request_medicine::where('id_request_ph',$r)->get()->first();
        
        if($break != null){
            $break1=$break->quantety;
            $break2=$break->id_waMedicin;
            $v = Warehouse_medicine::where('id', $break2)->get()->first();
            $vv=$v->price;
            $c=$vv*$break1;
            $cc+=$c;
        }
    }
    
    echo "$cc\n";
}





public function notAcceptrequestPharma($id)
{


$b=Bill_pharma::where('id',$id)->get()->first();

$b->update([
    'state_bill' => 'disallow',
]);


return response()->json(['message' => 'Request bill_pharma disallow successfully'], 200);

}



//.........................................................................................
public function loginpharma(Request $request)
{
    $fields = $request->validate([
        'email' => 'required|string',
        'password' => 'required|string'
    ]);

    $pharmacy = Pharmacy::where('email', $fields['email'])->first();

    if (!$pharmacy || !Hash::check($fields['password'], $pharmacy->password)) {
        return response()->json([
            'message' => 'Invalid email or password'
        ], 401);
    }

    $ss = [];
    $f = Pharmacy::where('state3', 'accept')->get();

    foreach ($f as $s) {
        $updatedDate = Carbon::parse($s->updated_at);
        $currentDate = Carbon::now();
        $monthsPassed = $currentDate->diffInMonths($updatedDate);

        if ($monthsPassed >= 1) {
            $s->state = "NotYetDetermined";
            $s->state2 = "NotYetDetermined";
            $s->state3 = "NotYetDetermined";
            $s->save();
        }

        $ss[] = $s;
    }
    if ($pharmacy->state3 !== 'accept') {
        return response()->json([
            'message' => 'Login not allowed for the provided state'
        ], 401);
    }

    $token = $pharmacy->createToken('pharma-token')->plainTextToken;

    $response = [
        'pharma' => $pharmacy,
        'token' => $token
    ];
   
    return response()->json($response, 200);
}
//......................................................................................
public function addMedicinPh(Request $request)
{
    $d=Auth::user();
    $dd=$d->id;
    $cmedicine= $request->validate([
        'price' => 'required',
        'quantety' => 'required',
        'name_company' => 'required|string',
        'name_medicine' => 'required|string',
    ]);
    $cv3 = $request->file('image');
    $cvName3 = $cv3->getClientOriginalName();
    $cvPath3 = $cv3->storeAs('public/uploads', $cvName3);
    $pharma = Pharma_medicine::create([
           
        'price' => $request->price,
        'quantety' => $request->quantety,
        'name_company' => $request->name_company,
        'name_medicine' => $request->name_medicine,
        'image'=>$cvPath3,
    ]);
    $x=$pharma->id;
    
    $v = Break_pharma_medicine::create([
           
        'id_pharma' => $dd,
        'id_ph_medicine' => $x,
        
        
    ]);
    return response()->json(['message' => 'pharmacy medicine saved successfully'], 200);

}
//.....................................................................
public function deleteMedicinePharma($id)
{
    $user = Pharma_medicine::find($id);

    if(empty($user)) {
        return response()->json([
            'message' => 'Pharma medicine not found'
        ], 404);
    }

    $user1 = $user->id;
    $x = Break_pharma_medicine::where('id_ph_medicine', $user1)->first();

    if ($x) {
        $x->delete();
    }

    $user->delete();

    return response()->json(['message' => 'Pharma deleted successfully'], 200);
}
//......................................................................................
public function showPharmacyProfile()
{
    $user = Auth::user();
    $id = $user->id;

    $pharmacy = Pharmacy::where('id', $id)->first();
    $address = AddressPharma::where('id_pharma', $id)->get();

    $responseData = [
        'pharmacy' => $pharmacy,
        'address' => $address,
    ];

    return response()->json($responseData);
}



//..............................................................
public function updatePharmamedicin(Request $request,$id)
{    $user = Pharma_medicine::find($id);

    if(empty($user)) {
        return response()->json([
            'message' => 'Pharma medicine not found'
        ], 404);
    }

     $pharma = Pharma_medicine::where('id', $id)->update($request->all());

    return response()->json(['data' => $pharma, 'message' => "updated", 200]);
}

//...........................................................................................
//..............................................................................................
public function Acceptrequestuser($id)
{
    $pharma_request = Bill_driver::find($id);

    if (!$pharma_request) {
        return response()->json(['error' => 'pharma not found'], 404);
    }

    $pharma_request->update([
        'state_bill' => 'accept',
    ]);

    
    $medicines = $pharma_request->medicines;

    
        $breakRequestMedicine = DB::table('break_user_request_medicine_ph')
        ->select('id_ph_medicine', 'quantety')
        ->get();
    
    foreach ($breakRequestMedicine as $breakMedicine) {
        $medicineId = $breakMedicine->id_ph_medicine;
        $requestedQuantity = $breakMedicine->quantety;
    
        $pharmaMedicine = DB::table('pharma_medicine')
            ->select('quantety')
            ->where('id', $medicineId)
            ->first();
    
        if ($pharmaMedicine) {
            $currentQuantity = $pharmaMedicine->quantety;
            $newQuantity = $currentQuantity - $requestedQuantity;
    
           
            DB::table('pharma_medicine')
                ->where('id', $medicineId)
                ->update(['quantety' => $newQuantity]);
        }
    }
    

    return response()->json([
        'message' => 'Bill driver accepted successfully',
        'info_office' => $pharma_request
    ], 200);
}
//.........................................................................................
public function notAcceptrequestuser($id)
{

    $pharma_request = Bill_driver::find($id);

    if (!$pharma_request) {
        return response()->json(['error' => 'pharma not found'], 404);
    }

    $pharma_request->update([
        'state_bill' => 'disallow',
    ]);

    return response()->json([
        'message' => 'Bill driver  disallow successfully',
        'info office' => $pharma_request
    ], 200);

}








// public function searchphmedicin(Request $request)
// {
//     $data = $request->validate([
//         'name' => 'required',
//         'id_pharma' => 'required',
//     ]);

//     $medicines = Pharma_medicine::join('break_pharma_medicine', 'pharma_medicine.id', '=', 'break_pharma_medicine.id_ph_medicine')
//         ->where('pharma_medicine.name_medicine', $data['name'])
//         ->where('break_pharma_medicine.id_pharma', $data['id_pharma'])
//         ->get();

//     if ($medicines->isEmpty()) {
//         return response()->json('No medicines found', 404);
//     }

//     return response()->json($medicines, 200);
// }


public function searchphmedicin(Request $request)
{
    $data = $request->validate([
        'name' => 'required',
        'id_pharma' => 'required',]
    );

    $medicines = Pharma_medicine::join('break_pharma_medicine', 'pharma_medicine.id', '=', 'break_pharma_medicine.id_ph_medicine')
 ->where('pharma_medicine.name_medicine', 'LIKE', '%' . $data['name']. '%')
        ->where('break_pharma_medicine.id_pharma', $data['id_pharma'])
        ->get();

    if ($medicines->isEmpty()) {
        return response()->json('No medicines found', 404);
    }

    return response()->json($medicines, 200);
}






public function showmedicinewabyid($id)
{
    $user1=Warehouse::find($id);
    $warehousemedicines = Break_warehouse_medicine::where('id_warehouse', $id)->get();

    $result = [];

    foreach ($warehousemedicines as $warehousemedicine) {
        $medicine = Warehouse_medicine::find($warehousemedicine->id_medicine_wa);

        if ($medicine) {
            $result[] = [
                'id' => $medicine->id,
                'price' => $medicine->price,
                'quantety' => $medicine->quantety,
                'name_medicine' => $medicine->name_medicine,
                'name_company' => $medicine->name_company,
                'image'=>$medicine->image,
            ];
        }
    }

    return response()->json($result, 200);
}
//...................................................................................................

public function show_medicine_pharma()
{
    $user = Auth::user();
    $user1 = $user->id;
    $phmedicines = Break_pharma_medicine::where('id_pharma', $user1)->get();

    $result = [];

    foreach ($phmedicines as $phmedicine) {
        $medicine = Pharma_medicine::find($phmedicine->id_ph_medicine);

        if ($medicine) {
            $result[] = [
                'id' => $medicine->id,
                'price' => $medicine->price,
                'quantity' => $phmedicine->quantety,
                'name_medicine' => $medicine->name_medicine,
                'name_company' => $medicine->name_company,
            ];
        }
    }

    return response()->json($result, 200);
}
//......................................................................................................
public function search_name_medicine(Request $request)
{
    $pharmacyId = $request->input('id_pharma');
    $medicineName = $request->input('name_medicine');

    $pharmacy = Break_pharma_medicine::find($pharmacyId);

    if (!$pharmacy) {
        return response()->json(['error' => 'Pharmacy not found'], 404);
    }

    $medicines = $pharmacy->medicines()->where('name_medicine', 'like', '%' . $medicineName . '%')->get();

    return response()->json($medicines, 200);
}
//......................................................................................................
public function add_complaintPh(Request $request)
{
    $user = Auth::user();
    $id_pharma = $user->id;
    
    $pharmacy = Pharmacy::find($id_pharma);
    $email = $pharmacy->email;
    $phone = $pharmacy->PhPhone;
    
    $data = $request->validate([
        'description' => 'required|string|max:191',
        'category_user' => 'required|string',
    ]);     

    $user = Complaint_pharma::create([
        'description' => $data['description'],
        'id_pharma' => $id_pharma,
        'his_email' => $email,
        'category_user' => $data['category_user'],       
        'his_phone' => $phone, 
    ]);

    return response()->json(['message' => 'user saved successfully'], 200);
}
//................................................................................................
public function subscription_ph()
{
    $user = Auth::user();
    $id_pharma = $user->id;

    $pharmacy = Pharmacy::find($id_pharma);
    $current_time = time();
    $created_time = strtotime($pharmacy->created_at);
    $months_difference = round(($current_time - $created_time) / (30 * 24 * 60 * 60)); 

    if ($months_difference >= 1) { 
        $pharmacy->state2 = 'disallow';
        $pharmacy->save();
        $pharmacy->delete();
        return response()->json(['message' => 'Subscription expired and deleted successfully'], 200);
    }

    $pharmacy->save();
    return response()->json(['message' => 'Subscription active'], 200);
}
//...........................................................................................










public function showAllRequestsPhbyph()
{
    $user = Auth::user();
    $id_pharma = $user->id;

  $requests = Break_ph_request_medicine::whereHas('pharmaRequest', function ($query) use ($id_pharma) {
    $query->where('id_pharma', $id_pharma);
})->with('medicine')->get();

$req = Pharma_request::where('id_bill_pharma', $id_pharma)->get();
$r = Bill_pharma::whereIn('state_bill', $req->pluck('id_pharma'))->get();

return response()->json([
    'requests' => $requests,
    'pharma_requests' => $req,
    'state_bill' => $r
], 200);
}










public function showmedicinephbyid($id)
{
    $user1 = Pharmacy::find($id);
    $x = Break_pharma_medicine::where('id_pharma', $id)->get();
    $result = [];

    foreach ($x as $xx) {
        $medicine = Pharma_medicine::find($xx->id_ph_medicine);
        

        if ($medicine) {
            $result[] = [
                'id' => $medicine->id,
                'price' => $medicine->price,
                'quantety' => $medicine->quantety,
                'name_medicine' => $medicine->name_medicine,
                'name_company' => $medicine->name_company,
                'image' => $medicine->image,
            ];
        }
    }
    

    return response()->json($result, 200);
}



public function showidmedicineph(Request $request, $id)
{
    $data = $request->validate([
        'idph' => 'required',
    ]);

    $pharmaMedicine = Pharma_medicine::join('break_pharma_medicine', 'pharma_medicine.id', '=', 'break_pharma_medicine.id_ph_medicine')
        ->where('pharma_medicine.id', $id)
        ->where('break_pharma_medicine.id_pharma', $data['idph'])
        ->first();

    if (!$pharmaMedicine) {
        return response()->json('error', 404);
    }

    return response()->json($pharmaMedicine, 200);
}

////////////////////////
///////////////////////////////////
///////////////////////////////////////////////
///////////////////////////////////////////////////////////

public function AcceptbillUserBypharma($id)
{
    $billuser = BillUser::find($id);
    if (!$billuser) {
        return response()->json(['error' => 'bill user not found'], 404);
    }
    $billuser->update([
        'statebill' => 'accept',
    ]);

    return response()->json(['message' => 'bill User accepted successfully'], 200);

}

////////////////////////
///////////////////////////////////
///////////////////////////////////////////////
///////////////////////////////////////////////////////////

public function notAcceptbillUserBypharma($id)
{
    $billuser = BillUser::find($id);
    if (!$billuser) {
        return response()->json(['error' => 'bill user not found'], 404);
    }
    $billuser->update([
        'statebill' => 'disallow',
    ]);

    return response()->json(['message' => 'bill User disallow successfully'], 200);

}



public function plusQuantetyPharma(Request $request, $id)
{
    $A = Auth::user();
    $r = $A->id;
    
    $request->validate([
        'quantety' => 'required',
    ]);
    
    $c = Pharma_medicine::where('id', $id)->first();
    $cc = $c->quantety;
    
    Pharma_medicine::where('id', $id)->update(['quantety' => $cc + $request->quantety]);
    return response()->json([
        'message' => 'update quantity successfully'
    ], 200);
}


public function minusQuantetyPharma(Request $request, $id)
{
    $A = Auth::user();
    $r = $A->id;

    $request->validate([
        'quantety' => 'required',
    ]);

    $c = Pharma_medicine::where('id', $id)->first();
    $cc = $c->quantety;

    if ($cc - $request->quantety < 0) {
        return response()->json(['message' => 'Quantity not available.'], 400);
    }

    Pharma_medicine::where('id', $id)->update(['quantety' => max(0, $cc - $request->quantety)]);

    return response()->json([
        'message' => 'update quantity successfully'
    ], 200);
}




}