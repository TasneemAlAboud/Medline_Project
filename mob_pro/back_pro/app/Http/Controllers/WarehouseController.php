<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use App\Models\Warehouse;
use App\Models\Warehouse_medicine;
use App\Models\Break_warehouse_medicine;
use App\Models\Pharma_request;
use App\Models\Break_ph_request_medicine;
use App\Models\Bill_pharma;
use App\Models\AddressWarehouse;
use Illuminate\Support\Facades\DB;

use Carbon\Carbon;

use App\Models\Complaint_warehouse;
use Illuminate\Support\Facades\Hash;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Facades\Validator;

use App\Http\Controllers\FileController as FileController;
class WarehouseController extends FileController
{






    public function updatewarhousimage(Request $request)
    {
        $in = Auth::user();
        $in1 = $in->id;
        $input = Warehouse::find($in1); // Use find() instead of get()
    
        if ($input) {
            $cv = $request->file('image');
            $cvName = $cv->getClientOriginalName();
            $cvPath = $cv->storeAs('public/uploads', $cvName);
    
            $input->image = $cvPath;
    
            $input->update(); // Use save() instead of update()
    
            return response()->json(['message' => 'Warehouse updated successfully'], 200);
        }
    
        return response()->json(['message' => 'Warehouse not found'], 401);
    }
    
    
    
    
    
    public function addAddressWarehouse(Request $request)
    {
        $f = Auth::user();
        $ff = $f->id;
        
        $request->validate([
            'Governorate_name' => 'required',
            'Area_name' => 'required',
            'street_name' => 'required',
        ]);
        
        $data = new AddressWarehouse();
        $data->id_warehouse = $ff;
        $data->street_name = $request->street_name;
        $data->Area_name = $request->Area_name;
        $data->Governorate_name = $request->Governorate_name;
        $data->save();
        return response()->json(['message' => 'address user saved successfully'], 200);
    }
    /////////
    
    public function deleteAddressWarehouse($id)
    {
    $d=AddressWarehouse::where('id',$id)->get()->first();
    $d->delete();
    return response()->json(['message' => 'address user delete successfully'], 200);
    }
    //////////
    public function updateAddressWarehouse(Request $request,$id)
    { $address = AddressWarehouse::where('id', $id)->update($request->all());
    
        return response()->json(['data' => $address, 'message' => "updated", 200]);
    }
    
    
    
    


//......................................................................................
public function ShowWarehouseProfile()
{
  $id1=Auth::user();
  $id=$id1->id;
   $data = Warehouse::where('id',$id)->get()->first();
   return  response()->json($data,200);


}

public function showidmedicinewa(Request $request, $id)
{
    $data = $request->validate([
        'idwa' => 'required',
    ]);

    $warehouseMedicine = Warehouse_medicine::join('break_warehouse_medicine', 'warehouse_medicine.id', '=', 'break_warehouse_medicine.id_medicine_wa')
        ->where('warehouse_medicine.id', $id)
        ->where('break_warehouse_medicine.id_warehouse', $data['idwa'])
        ->first();

    if (!$warehouseMedicine) {
        return response()->json('error', 404);
    }

    return response()->json($warehouseMedicine, 200);
}


 
// public function searchwamedicin(Request $request)
// {
//     $data = $request->validate([
//         'name' => 'required',
//         'id_warehouse' => 'required',
//     ]);

//     $medicines = Warehouse_medicine::join('break_warehouse_medicine', 'warehouse_medicine.id', '=', 'break_warehouse_medicine.id_medicine_wa')
//         ->where('warehouse_medicine.name_medicine', $data['name'])
//         ->where('break_warehouse_medicine.id_warehouse', $data['id_warehouse'])
//         ->get();

//     if ($medicines->isEmpty()) {
//         return response()->json('No medicines found', 404);
//     }

//     return response()->json($medicines, 200);
// }



public function searchwamedicin(Request $request)
{
    $data = $request->validate([
        'name' => 'required',
        'id_warehouse' => 'required',]
    );

    $medicines = Warehouse_medicine::join('break_warehouse_medicine', 'warehouse_medicine.id', '=', 'break_warehouse_medicine.id_medicine_wa')
->where('warehouse_medicine.name_medicine', 'LIKE', '%' . $data['name']. '%')
        ->where('break_warehouse_medicine.id_warehouse', $data['id_warehouse'])
        ->get();

    if ($medicines->isEmpty()) {
        return response()->json('No medicines found', 404);
    }

    return response()->json($medicines, 200);
}


















    // public function requestJoinWarehouse(Request $request)
    // {
    //     $data = $request->validate([
    //         'WaName' => 'required|string',
    //         'email' => 'required|email|max:191|unique:users,email',
    //         'password' => 'required',
    //         'WaPhone' => 'required',
    //         'license' => 'required',
    //         'Governorate_name' => 'required',
    //         'Area_name' => 'required',
    //         'street_name' => 'required',
    //     ]);
        
    //     if (!$data) {
    //         return response()->json([
    //             'message' => 'error'
    //         ], 200);
    //     }
    
    //     $input = Warehouse::where('email', $request->email)->first();
    
    //     if ($input) {
    //         return response()->json(['message' => 'There is a similar email, please use a new email'], 500);
    //     }
    
    //     $cv = $request->file('license');
    //     $cvName = $cv->getClientOriginalName();
    //     $cvPath = $cv->storeAs('public/uploads', $cvName);
    
    //     $image1 = null;
    //     $cvPath1 = null;
    //     if ($request->hasFile('image')) {
    //         $image1 = $request->file('image');
    //         $cvName1 = $image1->getClientOriginalName();
    //         $cvPath1 = $image1->storeAs('public/uploads', $cvName1);
    //     } else {
    //         $cvPath1 = null; // تعيين قيمة null عندما لا يتم تحديد صورة
    //     }
    
    //     $warehouse = Warehouse::create([
    //         'WaName' => $request->WaName,
    //         'WaPhone' => $request->WaPhone,
    //         'license' => $cvPath,
    //         'email' => $request->email,
    //         'image' => $cvPath1,
    //         'password' => Hash::make($request->password)
    //     ]);
    // $d=$warehouse->id;
    // $data = new AddressWarehouse();
    // $data->id_warehouse = $d;
    // $data->street_name = $request->street_name;
    // $data->Area_name = $request->Area_name;
    // $data->Governorate_name = $request->Governorate_name;
    // $data->save();
    //     return response()->json(['message' => 'Warehouse saved successfully'], 200);
    // }


   public function requestJoinWarehouse(Request $request)
{
    $data = $request->validate([
        'WaName' => 'required|string',
        'email' => 'required|email|max:191|unique:users,email',
        'password' => 'required',
        'WaPhone' => 'required|string|regex:/^09[0-9]{8}$/',
        'license' => 'required',
        'Governorate_name' => 'required',
        'Area_name' => 'required',
        'street_name' => 'required',
    ]);
    
    
    if (!$data) {
        return response()->json(['message' => 'error'], 200);
    }

    $input = Warehouse::where('email', $request->email)->first();

    if ($input) {
        return response()->json(['message' => 'There is a similar email, please use a new email'], 500);
    }

    $cv = $request->file('license');
    $cvName = $cv->getClientOriginalName();
    $cvPath = $cv->storeAs('public/uploads', $cvName);

    $image1 = null;
    $cvPath1 = null;
    if ($request->hasFile('image')) {
        $image1 = $request->file('image');
        $cvName1 = $image1->getClientOriginalName();
        $cvPath1 = $image1->storeAs('public/uploads', $cvName1);
    } else {
        $cvPath1 = null;
    }

    $warehouse = Warehouse::create([
        'WaName' => $request->WaName,
        'WaPhone' => $request->WaPhone,
        'license' => $cvPath,
        'email' => $request->email,
        'image' => $cvPath1,
        'password' => Hash::make($request->password),
        'state' => 'NotYetDetermined',
        'state2' => 'NotYetDetermined',
        'state3' => 'NotYetDetermined'
    ]);
    
    $d = $warehouse->id;
    $data = new AddressWarehouse();
    $data->id_warehouse = $d;
    $data->street_name = $request->street_name;
    $data->Area_name = $request->Area_name;
    $data->Governorate_name = $request->Governorate_name;
    $data->save();
    
    return response()->json(['message' => 'Warehouse saved successfully'], 200);
}

//..................................................................................................
public function loginWarehouse(Request $request)
{
    $fields = $request->validate([
        'email' => 'required|string',
        'password' => 'required|string'
    ]);

    $warehouse = Warehouse::where('email', $fields['email'])->first();

    if (!$warehouse || !Hash::check($fields['password'], $warehouse->password)) {
        return response()->json([
            'message' => 'Invalid email or password'
        ], 401);
    }
    $ss = [];
    $f = Warehouse::where('state3', 'accept')->get();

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

    if ($warehouse->state3 !== 'accept') {
        return response()->json([
            'message' => 'Login not allowed for the provided state'
        ], 401);
    }

    $token = $warehouse->createToken('warehouse-token')->plainTextToken;

    $response = [
        'warehouse' => $warehouse,
        'token' => $token
    ];

    return response()->json($response, 200);
}
//..............................................................................................
public function addMedicinWa(Request $request)
{
    $d = Auth::user();
    $dd = $d->id;
    $cmedicine = $request->validate([
        'price' => 'required',
        'quantety' => 'required',
        'name_company' => 'required|string',
        'name_medicine' => 'required|string',
    ]);

    $cvPath3 = null; // تعيين القيمة الافتراضية لمسار الصورة إلى قيمة فارغة

    if ($request->hasFile('image')) {
        $cv3 = $request->file('image');
        $cvName3 = $cv3->getClientOriginalName();
        $cvPath3 = $cv3->storeAs('public/uploads', $cvName3);
    }

    $warehouse = Warehouse_medicine::create([
        'price' => $request->price,
        'quantety' => $request->quantety,
        'name_company' => $request->name_company,
        'name_medicine' => $request->name_medicine,
        'image' => $cvPath3,
    ]);
    $x = $warehouse->id;

    $v = Break_warehouse_medicine::create([
        'id_warehouse' => $dd,
        'id_medicine_wa' => $x,
    ]);

    return response()->json(['message' => 'Warehouse medicine saved successfully'], 200);
}
//.......................................................................

//..........................................................................
public function deleteMedicineWarehouse($id)
{
    $user = Warehouse_medicine::find($id);

    if(empty($user)) {
        return response()->json([
            'message' => 'Warehouse medicine not found'
        ], 404);
    }

    $user1 = $user->id;

    $x = Break_warehouse_medicine::where('id_medicine_wa', $user1)->first();

    if ($x) {
        $x->delete();
    }

    $user->delete();

    return response()->json(['message' => 'Warehouse deleted successfully'], 200);
}
//..................................................................................
public function showmedicinewa()
{
    $user = Auth::user();
    $user1 = $user->id;
    $warehousemedicines = Break_warehouse_medicine::where('id_warehouse', $user1)->get();

    $result = [];

    foreach ($warehousemedicines as $warehousemedicine) {
        $medicine = Warehouse_medicine::find($warehousemedicine->id_medicine_wa);

        if ($medicine) {
            $result[] = [
                'id' => $medicine->id,
                'price' => $medicine->price,
                'quantity' => $medicine->quantity,
                'name_medicine' => $medicine->name_medicine,
                'name_company' => $medicine->name_company,
            ];
        }
    }

    return response()->json($result, 200);
}
//..................................................................................

//.....................................................................
public function updateWarehousemedicin(Request $request,$id)
{ $warehouse = Warehouse_medicine::where('id', $id)->update($request->all());

    return response()->json(['data' => $warehouse, 'message' => "updated", 200]);
}
//........................................................................
public function subscription_wa()
{
    $user = Auth::user();
    $id_pharma = $user->id;

    $pharmacy = Warehouse::find($id_pharma);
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
///////////////////////////////
public function delete_requests($id)
{
    $pharmaRequest = Pharma_request::find($id);

    if (empty($pharmaRequest)) {
        return response()->json([
            'message' => 'Error: Pharma request not found'
        ], 200);
    }

    $id_bill_pharma = $pharmaRequest->id_bill_pharma;

    $billPharma = Bill_pharma::where('id_bill_pharma', $id_bill_pharma)->first();

    if (empty($billPharma)) {
        return response()->json([
            'message' => 'Error: Invalid bill or bill not found'
        ], 200);
    }

    if ($billPharma->state_bill === 'accept') {
        $pharmaRequest->delete(); // حذف الناعم
        return response()->json(['message' => 'Pharma_request deleted successfully'], 200);
    } else {
        return response()->json([
            'message' => 'Error: Invalid bill state or bill not in "accept" state'
        ], 200);
    }
}





public function showAllRequestsPh()
{
    $requests = Break_ph_request_medicine::with('medicine')->get();

    return response()->json($requests, 200);
}



public function ShowWarhouseProfile()
{
    $user = Auth::user();
    $id = $user->id;

    $warehouse = Warehouse::where('id', $id)->first();
    $address = AddressWarehouse::where('id_warehouse', $id)->get();

    $responseData = [
        'warehouse' => $warehouse,
        'address' => $address,
    ];

    return response()->json($responseData);
}

public function plusQuantetyWarehouse(Request $request, $id)
{
    $A = Auth::user();
    $r = $A->id;
    
    $request->validate([
        'quantety' => 'required',
    ]);
    
    $c = Warehouse_medicine::where('id', $id)->first();
    $cc = $c->quantety;
    
    Warehouse_medicine::where('id', $id)->update(['quantety' => $cc + $request->quantety]);
    return response()->json([
        'message' => 'update quantity successfully'
    ], 200);
}

public function minusQuantetyWarehouse(Request $request, $id)
{
    $A = Auth::user();
    $r = $A->id;

    $request->validate([
        'quantety' => 'required',
    ]);

    $c = Warehouse_medicine::where('id', $id)->first();
    $cc = $c->quantety;

    if ($cc - $request->quantety < 0) {
        return response()->json(['message' => 'Quantity not available.'], 400);
    }

    Warehouse_medicine::where('id', $id)->update(['quantety' => max(0, $cc - $request->quantety)]);

    return response()->json([
        'message' => 'update quantity successfully'
    ], 200);
}


}
