import React , { Component } from 'react';
import { BrowserRouter, Route ,Switch } from 'react-router-dom'
import './App.css';

import Login from './pages/Login';
import Home from './pages/Home';
import SignUp from './pages/SignUp';
import { LoadingPage } from './pages/LoadingPage';
import { AppProvider } from './AppContext';
import { ShowMedicine } from './pages/ShowMedicine/';
import { ShowWarehouseMedicines } from './pages/ShowWarehouseMedicines';
import HomePharmacy from './pages/HomePharmacy';
import Cart from './pages/Cart/Cart';
import ShowWarehouses from './pages/ShowWarehouses';
import ShowPharmaciesAdmin from './pages/ShowPharmaciesAdmin';
import ShowWarehousesAdmin from './pages/ShowWarehousesAdmin';
import { ShowWarehouseMedicinesAdmin } from './pages/ShowWarehouseMedicinesAdmin';
import { ShowPharmacyMedicinesAdmin } from './pages/ShowPharmacyMedicinesAdmin';
import PharmaciesLicenses from './pages/PharmaciesLicenses';
import AcceptantPharmacyLicenses from './pages/AcceptantPharmacyLicneses';
import NonAcceptPharmacyLicenses from './pages/NonAcceptPharmacyLicenses';
import WarehousesLicenses from './pages/WarehousesLicenses';
import AcceptantWarhouseLicense from './pages/AcceptantWarehouseLicenses'
import CVDriver from './pages/CVDriver';
import AcceptantCvDriver from './pages/AcceptantCvDriver'
import NonAcceptCvDriver from './pages/NonAcceptCvDriver'
import { Complaints } from './pages/Complaints';
import Myprofile from './pages/myprofile/Myprofile';
import Adminprofile from './pages/myprofileadmin/Adminprofile';
import OnGoingOrders from './pages/OnGoingOrders';
import OnGoingOrdersWa from './pages/OnGoingOrdersWa';
import UserOrders from './pages/UserOrders';
import { PaypagePh } from './pages/PaypagePh';
import { LoadingPagePay } from './pages/LoadingPagePay';
import AcceptantOrderPh from './pages/AcceptantOrderPh';
import NonAcceptWarehouseLicenses from './pages/NonAcceptWarehouseLicenses';
import AcceptantOrderWa from './pages/AcceptantOrderWa';
import { PayPhImages } from './pages/PayPhIamges';
import AcceptantPaymentImagesph from './pages/AcceptantPaymentImagesPh';
import NonAcceptPaymentImagesPh from './pages/NonAcceptPaymentImagesPh';
import PayWaImages from './pages/PayWaIamges';
import AcceptantPaymentImagesWa from './pages/AcceptantPaymentImagesWa';
import NonAcceptPaymentImagesWa from './pages/NonAcceptPaymentImagesWa';
import OnGoingOrdersUser from './pages/OnGoingOrdersUser';
import AcceptantUsersOrders from './pages/AcceptantUsersOrders';
import NonAcceptUsersOrders from './pages/NonAcceptUsersOrders';
import { RejectedPaypage } from './pages/RejectedPaypage';
import { RejectedLicensepage } from './pages/RejectedLicensepage';
import AddAddress from './pages/AddAddress';
import ShowComplaints from './pages/ShowCompliants';

class App extends Component {
  
  componentDidMount() {
    const loginTime = localStorage.getItem('loginTime');
    const currentTime=new Date().getTime();
    if(loginTime){
      const sessionDuration=6*60*60*1000;
      if(currentTime -loginTime>sessionDuration){
        localStorage.removeItem('loginTime');
        window.location.href='/login';
      }
    }
    }
  render() {

    return (
      <BrowserRouter>
      <AppProvider>
        <Switch>
        <Route exact path='/' component={Home} />
        <Route path='/login' component={Login} />
        <Route path='/signup' component={SignUp} />
        <Route path='/home' component={Home} />
        <Route path='/cart' component={Cart} />
        <Route path='/complaints' component={Complaints} />
        <Route path='/complain' component={ShowComplaints} />
        <Route path='/addaddress' component={AddAddress} />
        <Route path='/homepharmacy' component={HomePharmacy} />
        <Route path='/profile' component={Myprofile} />
        <Route path='/profileAdmin' component={Adminprofile} />
        <Route path="/loadingpage" component={LoadingPage} />
        <Route path="/loadingpaypage" component={LoadingPagePay} />
        <Route path="/paypageph" component={PaypagePh} />
        <Route path="/showpayph" component={PayPhImages} />
        <Route path="/AcceptantPaymentIamgesPh" component={AcceptantPaymentImagesph} />
        <Route path="/DeletedPaymentImagesPh" component={NonAcceptPaymentImagesPh} />
        <Route path="/showpaywa" component={PayWaImages} />
        <Route path="/AcceptantPaymentIamgesWa" component={AcceptantPaymentImagesWa} />
        <Route path="/DeletedPaymentImagesWa" component={NonAcceptPaymentImagesWa} />
        <Route path="/AcceptantOrderUsers" component={AcceptantUsersOrders} />
        <Route path="/DeletedOrderUsers" component={NonAcceptUsersOrders} />
        <Route path="/showmedicine" component={ShowMedicine} />
        <Route path="/showwarehouses" component={ShowWarehouses} />
        <Route path="/ongoingordersuser" component={OnGoingOrdersUser} />
        <Route path="/userorders" component={UserOrders} />
        <Route path="/ongoingorders" component={OnGoingOrders} />
        <Route path="/ongoingorderswa" component={OnGoingOrdersWa} />
        <Route path="/acceptantorderwa" component={AcceptantOrderWa} />
        <Route path="/acceptantorders" component={AcceptantOrderPh} />
        <Route path="/pharmacieslicenses" component={PharmaciesLicenses} />
        <Route path="/AcceptantPhLicenses" component={AcceptantPharmacyLicenses} />
        <Route path="/DeletedPhLicenses" component={NonAcceptPharmacyLicenses} />
        <Route path="/warehouseslicenses" component={WarehousesLicenses} />
        <Route path="/AcceptantWaLicenses" component={AcceptantWarhouseLicense} />
        <Route path="/DeletedWaLicenses" component={NonAcceptWarehouseLicenses} />
        <Route path="/cvdriver" component={CVDriver} />
        <Route path="/AcceptantCVLicenses" component={AcceptantCvDriver} />
        <Route path="/DeletedCVLicenses" component={NonAcceptCvDriver} />
        <Route path="/adminpharmacies" component={ShowPharmaciesAdmin} />
        <Route path="/adminwarehouses" component={ShowWarehousesAdmin} />
        <Route path="/showwarehousemedicines" component={ShowWarehouseMedicines} />
        <Route path="/showwarehousemedicinesadmin" component={ShowWarehouseMedicinesAdmin} />
        <Route path="/showpharmamedicineadmin" component={ShowPharmacyMedicinesAdmin} />
        <Route path="/rejectedpaypage" component={RejectedPaypage} />
        <Route path="/rejectedlicensepage" component={RejectedLicensepage} />
        </Switch>
        </AppProvider>
      </BrowserRouter>
    )
  }
}

export default App;
