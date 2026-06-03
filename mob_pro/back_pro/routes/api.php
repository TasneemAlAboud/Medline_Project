<?php

use App\Http\Controllers\AdminController;
use App\Http\Controllers\DriverController;
use App\Http\Controllers\PharmaController;
use App\Http\Controllers\UserController;
use App\Http\Controllers\WarehouseController;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Route;

Route::middleware('auth:sanctum')->get('/user', function (Request $request) {
    return $request->user();
});
//admin
Route::post('loginAdmin', [AdminController::class, 'loginAdmin']);
//.....................................................................................
//driver
Route::post('requestJoinDriver', [DriverController::class, 'requestJoinDriver']);
Route::post('loginDriver', [DriverController::class, 'loginDriver']);
//.......................................................................................
//warehouse
Route::post('requestJoinWarehouse', [WarehouseController::class, 'requestJoinWarehouse']);
Route::post('loginWarehouse', [WarehouseController::class, 'loginWarehouse']);
Route::post('logoutWarehouse', [WarehouseController::class, 'logoutWarehouse']);
//......................................................................................
//pharmacy
Route::post('requestJoinPharma', [PharmaController::class, 'requestJoinPharma']);
Route::post('loginpharma', [PharmaController::class, 'loginpharma']);
//......................................................................................
//user
Route::post('register', [UserController::class, 'register']);
Route::post('loginUser', [UserController::class, 'loginUser']);
//.......................................................................................
Route::get('showAllAcceptrequestfromdriver', [DriverController::class, 'showAllAcceptrequestfromdriver']);
Route::post('Acceptrequestuser_driver/{id}', [DriverController::class, 'Acceptrequestuser_driver']);

Route::middleware('auth:sanctum')->group(function () {
    //Admin
    Route::post('download', [AdminController::class, 'download']);
    Route::get('share', [AdminController::class, 'share']);
    Route::get('share2', [AdminController::class, 'share2']);
    Route::post('addFavoretAdmin/{id}', [AdminController::class, 'addFavoretAdmin']);
    Route::post('logout', [AdminController::class, 'logout']);
    Route::get('ShowAdminProfile', [AdminController::class, 'ShowAdminProfile']);
    Route::post('updateprofileAdmin', [AdminController::class, 'updateprofileAdmin']);
    Route::get('show_complaintsPh', [AdminController::class, 'show_complaintsPh']);
    Route::get('show_complaintsWa', [AdminController::class, 'show_complaintsWa']);
    Route::get('show_complaintWa_byId/{id}', [AdminController::class, 'show_complaintWa_byId']);
    Route::get('show_complaintPh_byId/{id}', [AdminController::class, 'show_complaintPh_byId']);
    Route::post('add_Driver', [AdminController::class, 'add_Driver']);
    Route::post('add_pharmacy', [AdminController::class, 'add_pharmacy']);
    Route::post('add_warehouse', [AdminController::class, 'add_warehouse']);
    Route::post('add_user', [AdminController::class, 'add_user']);
    Route::delete('delete_user/{id}', [AdminController::class, 'soft_delete_user']);
    Route::delete('delete_pharmacy/{id}', [AdminController::class, 'soft_delete_pharmacy']);
    Route::delete('delete_warehouse/{id}', [AdminController::class, 'soft_delete_warehouse']);
    Route::delete('delete_driver/{id}', [AdminController::class, 'soft_delete_driver']);
    Route::post('back_from_soft_delete_wa/{id}', [AdminController::class, 'back_from_soft_delete_wa']);
    Route::post('back_from_soft_delete_ph/{id}', [AdminController::class, 'back_from_soft_delete_ph']);
    Route::post('back_from_soft_delete_user/{id}', [AdminController::class, 'back_from_soft_delete_user']);
    Route::post('back_from_soft_delete_dr/{id}', [AdminController::class, 'back_from_soft_delete_dr']);
    Route::put('update_pharmacy/{id}', [AdminController::class, 'update_pharmacy']);
    Route::put('update_warehouse/{id}', [AdminController::class, 'update_warehouse']);
    Route::get('AcceptDriver/{id}', [AdminController::class, 'AcceptDriver']);
    Route::get('AcceptWarehouse/{id}', [AdminController::class, 'AcceptWarehouse']);
    Route::get('AcceptPharma/{id}', [AdminController::class, 'AcceptPharma']);
    Route::get('AcceptWarehouse1/{id}', [AdminController::class, 'AcceptWarehouse1']);
    Route::get('AcceptPharma1/{id}', [AdminController::class, 'AcceptPharma1']);
    Route::get('AcceptWarehouse2/{id}', [AdminController::class, 'AcceptWarehouse2']);
    Route::get('AcceptPharma2/{id}', [AdminController::class, 'AcceptPharma2']);
    Route::get('notAcceptDriver/{id}', [AdminController::class, 'notAcceptDriver']);
    Route::get('notAcceptWarehouse/{id}', [AdminController::class, 'notAcceptWarehouse']);
    Route::get('notAcceptPharma/{id}', [AdminController::class, 'notAcceptPharma']);
    Route::get('notAcceptWarehouse1/{id}', [AdminController::class, 'notAcceptWarehouse1']);
    Route::get('notAcceptPharma1/{id}', [AdminController::class, 'notAcceptPharma1']);
    Route::get('notAcceptWarehouse2/{id}', [AdminController::class, 'notAcceptWarehouse2']);
    Route::get('notAcceptPharma2/{id}', [AdminController::class, 'notAcceptPharma2']);
    Route::get('showAllAcceptPharma', [AdminController::class, 'showAllAcceptPharma']);
    Route::get('showAllAcceptWarehouse', [AdminController::class, 'showAllAcceptWarehouse']);
    Route::get('showAllAcceptDriver', [AdminController::class, 'showAllAcceptDriver']);
    Route::get('showAllAcceptPharma1', [AdminController::class, 'showAllAcceptPharma1']);
    Route::get('showAllAcceptWarehouse1', [AdminController::class, 'showAllAcceptWarehouse1']);
    Route::get('showAllAcceptPharma2', [AdminController::class, 'showAllAcceptPharma2']);
    Route::get('showAllAcceptWarehouse2', [AdminController::class, 'showAllAcceptWarehouse2']);
    Route::get('showAllNotYetDeterminedPharma', [AdminController::class, 'showAllNotYetDeterminedPharma']);
    Route::get('showAllNotYetDeterminedWarehouse', [AdminController::class, 'showAllNotYetDeterminedWarehouse']);
    Route::get('showAllNotYetDeterminedDriver', [AdminController::class, 'showAllNotYetDeterminedDriver']);
    Route::post('showPharma/{id}', [AdminController::class, 'showPharma']);
    Route::post('showWarehouse/{id}', [AdminController::class, 'showWarehouse']);
    Route::get('showPharmaAndAddressID/{id}', [AdminController::class, 'showPharmaAndAddressID']);
    Route::post('showDriver/{id}', [AdminController::class, 'showDriver']);
    Route::get('showpay', [AdminController::class, 'showpay']);
    Route::post('updateprofilewarehousebyAdmin/{id}', [AdminController::class, 'updateprofilewarehousebyAdmin']);
    Route::post('updateprofilepharmacybyAdmin/{id}', [AdminController::class, 'updateprofilepharmacybyAdmin']);
    Route::get('showAlldisallowPharma', [AdminController::class, 'showAlldisallowPharma']);
    Route::get('showAlldisallowWarehouse', [AdminController::class, 'showAlldisallowWarehouse']);
    Route::get('showAlldisallowDriver', [AdminController::class, 'showAlldisallowDriver']);
    Route::get('showAlldisallowPharma1', [AdminController::class, 'showAlldisallowPharma1']);
    Route::get('showAlldisallowWarehouse1', [AdminController::class, 'showAlldisallowWarehouse1']);
    Route::get('showAlldisallowPharma2', [AdminController::class, 'showAlldisallowPharma2']);
    Route::get('showAlldisallowWarehouse2', [AdminController::class, 'showAlldisallowWarehouse2']);

    //pharmacy
    Route::get('showPharmacyProfile', [PharmaController::class, 'showPharmacyProfile']);
    Route::post('create_bill_user_pharma', [PharmaController::class, 'create_bill_user_pharma']);
    Route::post('addrequestuserrasheta/{id}', [PharmaController::class, 'addrequestuserrasheta']);

    Route::post('updatepharmaimage', [PharmaController::class, 'updatepharmaimage']);

    Route::post('plusQuantetyPharma/{id}', [PharmaController::class, 'plusQuantetyPharma']);
    Route::post('minusQuantetyPharma/{id}', [PharmaController::class, 'minusQuantetyPharma']);

    Route::get('AcceptbillUserBypharma/{id}', [PharmaController::class, 'AcceptbillUserBypharma']);
    Route::get('notAcceptbillUserBypharma/{id}', [PharmaController::class, 'notAcceptbillUserBypharma']);

    Route::post('addAddressBillUser/{id}', [PharmaController::class, 'addAddressBillUser']);

    Route::post('ShowBillnotAccepectbyPharmaforUser', [PharmaController::class, 'ShowBillnotAccepectbyPharmaforUser']);

    Route::post('addrequestuser', [PharmaController::class, 'addrequestuser']);

    Route::get('ShowBillnotAccepectbyWarehouse', [PharmaController::class, 'ShowBillnotAccepectbyWarehouse']);
    Route::get('ShowBillNotYetDeterminedbyWarehouse', [PharmaController::class, 'ShowBillNotYetDeterminedbyWarehouse']);

    Route::post('updateAddressPharma/{id}', [PharmaController::class, 'updateAddressPharma']);

    Route::post('deleteAddressPharma/{id}', [PharmaController::class, 'deleteAddressPharma']);
    Route::post('addAddressPharma', [PharmaController::class, 'addAddressPharma']);
    Route::get('ShowBillAccepectbyWarehouse', [PharmaController::class, 'ShowBillAccepectbyWarehouse']);
    Route::post('searchphmedicin', [PharmaController::class, 'searchphmedicin']);
    Route::post('showidmedicineph/{id}', [PharmaController::class, 'showidmedicineph']);
    Route::get('showmedicinephbyid/{id}', [PharmaController::class, 'showmedicinephbyid']);
    Route::get('show_medicine_pharma', [PharmaController::class, 'show_medicine_pharma']);
    Route::get('search_name_medicine', [PharmaController::class, 'search_name_medicine']);
    Route::post('request_medicine', [PharmaController::class, 'request_medicine']);
    Route::post('pay_pharma/{id}', [PharmaController::class, 'pay_pharma']);
    Route::get('create_bill_pharma', [PharmaController::class, 'create_bill_pharma']);
    Route::post('add_complaintPh', [PharmaController::class, 'add_complaintPh']);

    Route::post('create_bill_user', [PharmaController::class, 'create_bill_user']);
    Route::post('addMedicinPh', [PharmaController::class, 'addMedicinPh']);
    Route::post('subscription_ph', [PharmaController::class, 'subscription_ph']);
    Route::put('updatePharmamedicin/{id}', [PharmaController::class, 'updatePharmamedicin']);
    Route::delete('deleteMedicinePharma/{id}', [PharmaController::class, 'deleteMedicinePharma']);

    Route::post('Acceptrequestuser/{id}', [PharmaController::class, 'Acceptrequestuser']);
    Route::post('notAcceptrequestuser/{id}', [PharmaController::class, 'notAcceptrequestuser']);
    Route::get('showmedicinewabyid/{id}', [PharmaController::class, 'showmedicinewabyid']);
    Route::get('showAllRequestsPhbyph', [PharmaController::class, 'showAllRequestsPhbyph']);

    Route::get('notAcceptrequestPharma/{id}', [PharmaController::class, 'notAcceptrequestPharma']);
    Route::get('AcceptrequestPharma/{id}', [PharmaController::class, 'AcceptrequestPharma']);
    Route::post('calculationPrice/{id}', [PharmaController::class, 'calculationPrice']);

    Route::get('ShowBillNotYetpharmabypharma', [PharmaController::class, 'ShowBillNotYetpharmabypharma']);

    Route::get('ShowBillacceptpharmabypharma', [PharmaController::class, 'ShowBillacceptpharmabypharma']);

    Route::get('ShowBilldisallowpharmabypharma', [PharmaController::class, 'ShowBilldisallowpharmabypharma']);
    //...............................................................................................
    //warehouse
    Route::get('ShowWarhouseProfile', [WarehouseController::class, 'ShowWarhouseProfile']);
    Route::post('updatewarhousimage', [WarehouseController::class, 'updatewarhousimage']);
    Route::post('deleteAddressWarehouse/{id}', [WarehouseController::class, 'deleteAddressWarehouse']);
    Route::post('updateAddressWarehouse/{id}', [WarehouseController::class, 'updateAddressWarehouse']);
    Route::post('addAddressWarehouse', [WarehouseController::class, 'addAddressWarehouse']);
    Route::get('ShowWarehouseProfile', [WarehouseController::class, 'ShowWarehouseProfile']);
    Route::put('update', [WarehouseController::class, 'update']);
    Route::get('showmedicinewa', [WarehouseController::class, 'showmedicinewa']);
    Route::get('showAllRequestsPh', [WarehouseController::class, 'showAllRequestsPh']);
    Route::delete('deleteMedicineWarehouse/{id}', [WarehouseController::class, 'deleteMedicineWarehouse']);
    Route::post('add_complaintWa', [WarehouseController::class, 'add_complaintWa']);
    Route::put('updateWarehousemedicin/{id}', [WarehouseController::class, 'updateWarehousemedicin']);
    Route::post('subscription_wa', [WarehouseController::class, 'subscription_wa']);
    Route::post('addMedicinWa', [WarehouseController::class, 'addMedicinWa']);

    Route::post('minusQuantetyWarehouse/{id}', [WarehouseController::class, 'minusQuantetyWarehouse']);
    Route::post('plusQuantetyWarehouse/{id}', [WarehouseController::class, 'plusQuantetyWarehouse']);

    Route::delete('delete_requests/{id}', [WarehouseController::class, 'delete_requests']);
    Route::post('showidmedicinewa/{id}', [WarehouseController::class, 'showidmedicinewa']);
    Route::post('searchwamedicin', [WarehouseController::class, 'searchwamedicin']);

    //user
    Route::post('deletFavoret/{id}', [UserController::class, 'deletFavoret']);
    Route::post('deletFavoretAdmin/{id}', [UserController::class, 'deletFavoretAdmin']);
    Route::get('ShowAcceptDriverbyUser', [UserController::class, 'ShowAcceptDriverbyUser']);

    Route::get('ShowBillacceUserbyUser', [UserController::class, 'ShowBillacceUserbyUser']);
    Route::get('ShowBilldisUserbyUser', [UserController::class, 'ShowBilldisUserbyUser']);
    Route::get('ShowBillNotYetAccUserbyUser', [UserController::class, 'ShowBillNotYetAccUserbyUser']);

    Route::post('deletecomplaint_userId/{id}', [UserController::class, 'deletecomplaint_userId']);
    Route::post('updatecomplaint_userId/{id}', [UserController::class, 'updatecomplaint_userId']);

    Route::get('showcomplaint_userId/{id}', [UserController::class, 'showcomplaint_userId']);
    Route::get('showallcomplaint_user', [UserController::class, 'showallcomplaint_user']);

    Route::post('addcomplaint_user', [UserController::class, 'addcomplaint_user']);
    Route::get('showallMyuserComplaint', [UserController::class, 'showallMyuserComplaint']);

    Route::get('showpharmawithaddress', [UserController::class, 'showpharmawithaddress']);

    Route::get('showFavoritesByUser', [UserController::class, 'showFavoritesByUser']);
    Route::post('addFavoret/{id}', [UserController::class, 'addFavoret']);

    Route::get('showfavoretbyUserAdmin', [UserController::class, 'showfavoretbyUserAdmin']);

    Route::post('searchByNamepharma', [UserController::class, 'searchByNamepharma']);
    Route::post('updateprofileUser', [UserController::class, 'updateprofileUser']);
    Route::get('ShowPharmaProfile', [UserController::class, 'ShowPharmaProfile']);

    Route::get('showPayWA', [UserController::class, 'showPayWA']);

    Route::get('showPayPH', [UserController::class, 'showPayPH']);

    Route::post('equalityPIN', [UserController::class, 'equalityPIN']);

    Route::post('logoutUser', [UserController::class, 'logoutUser']);
    Route::post('valuationDr', [UserController::class, 'valuationDr']);
    Route::post('valuationPh', [UserController::class, 'valuationPh']);
    Route::get('countStarOne/{id}', [UserController::class, 'countStarOne']);
    Route::get('countStarTwo/{id}', [UserController::class, 'countStarTwo']);
    Route::post('imagePayph', [UserController::class, 'imagePayph']);
    Route::post('imagePaywa', [UserController::class, 'imagePaywa']);
    Route::post('deleteAddressUser/{id}', [UserController::class, 'deleteAddressUser']);
    Route::post('updateAddressUser/{id}', [UserController::class, 'updateAddressUser']);
    Route::post('addAddressuser', [UserController::class, 'addAddressuser']);
    Route::get('ShowBillAccepectbyPharma', [UserController::class, 'ShowBillAccepectbyPharma']);
    Route::get('ShowBillnotAccepectbyPharma', [UserController::class, 'ShowBillnotAccepectbyPharma']);
    Route::get('ShowBillNotYetDeterminedbyPharma', [UserController::class, 'ShowBillNotYetDeterminedbyPharma']);
    //..............................................................................................
    //driver

    Route::get('ShowDriverProfile', [DriverController::class, 'ShowDriverProfile']);

    Route::get('ShowAcceptDriverbyDriver', [DriverController::class, 'ShowAcceptDriverbyDriver']);

    Route::get('ShowBillNotYetAcceptByDriver', [DriverController::class, 'ShowBillNotYetAcceptByDriver']);

    Route::post('updateDriverimage', [DriverController::class, 'updateDriverimage']);
    Route::post('addAddressDriver', [DriverController::class, 'addAddressDriver']);
    Route::post('deleteAddressDriver/{id}', [DriverController::class, 'deleteAddressDriver']);
    Route::post('updateAddressDriver/{id}', [DriverController::class, 'updateAddressDriver']);
    Route::get('showAllAcceptrequestfromdriver', [DriverController::class, 'showAllAcceptrequestfromdriver']);
    Route::post('Acceptrequestuser_driver/{id}', [DriverController::class, 'Acceptrequestuser_driver']);

    Route::post('AcceptBillUserByDriver/{id}', [DriverController::class, 'AcceptBillUserByDriver']);

    Route::post('showPin/{id}', [DriverController::class, 'showPin']);

    Route::get('showallMydriverComplaint', [DriverController::class, 'showallMydriverComplaint']);

    Route::get('showallcomplaint_driver', [DriverController::class, 'showallcomplaint_driver']);
    Route::post('addcomplaint_driver', [DriverController::class, 'addcomplaint_driver']);
    Route::get('showcomplaint_driverId/{id}', [DriverController::class, 'showcomplaint_driverId']);

    Route::post('deletecomplaint_driverId/{id}', [DriverController::class, 'deletecomplaint_driverId']);
    Route::post('updatecomplaint_driverId/{id}', [DriverController::class, 'updatecomplaint_driverId']);

});
