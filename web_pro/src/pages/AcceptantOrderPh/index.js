import React, { useContext } from 'react';
import 'bootstrap/dist/css/bootstrap.min.css';
import { AppContext } from '../../AppContext';
import { useEffect } from 'react';
import { NavLink,Link } from 'react-router-dom';
import axios from 'axios';
import Sidebar from '../../components/sidebar/Sidebar';
import log from '../../components/Assets/mid.png';
import './index.css'
const AcceptantOrderPh = () => {

    const tokeen = JSON.parse(localStorage.getItem("userData"))
    const config = {
        headers: {
            "Accept": "application/json",
            'Authorization': `Bearer ${tokeen}`,
        }
    }
   
    const{AcceptPHorders,setAcceptPHorders}=useContext(AppContext);
    const {sidebaropen ,setsidebaropen}=useContext(AppContext);
    const {IP ,setIP}=useContext(AppContext);
   useEffect(e=> {

        axios.get(
            IP+"ShowBillacceptpharmabypharma",
            config
           ).then(res=>    {
            if(res.status){
                setAcceptPHorders(res.data);
            }

            else{
            }
                
            }).catch(function (error) {
                });
           
      },[]);
      if(AcceptPHorders==="لا توجد فواتير بهذا الحالة"){
        return (
          <div className="onGo">
            <div className="si">
              {sidebaropen && <Sidebar />}
              </div>
              <div className="navv">
                <nav className="navbar navbar-expand-md ">
                  <div className="container-xxl ">
                <Link className="navbar-brand " >
                    <button onClick={()=>{setsidebaropen(true)}} className="listbtn">
                <i class="bi bi-list list"></i>
                </button>
                  <img id="imglogo"src={log}alt="Logo Image" /> 
                    <span id="GoPharme" className=" fw-bold">
                        GoPharme
                    </span>
                </Link>
                <button className="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#main-nav" aria-controls="main-nav" aria-expanded="false" aria-label="Toggle navigation">
                    <span className="navbar-toggler-icon"></span>
                </button>
  
                <div id="link" className="collapse navbar-collapse justify-content-end align-center">
                    <ul className="navbar-nav">
                    
                        <li className='nav-item'>
                                  <NavLink className='nav-link text-light mx-2  rounded-pill fw-light' to='/profile'><i id="proic" class="bi bi-person-fill"></i></NavLink>
                              </li>
                        <li className="nav-item">
                        <NavLink className="nav-link text-light mx-2  rounded-pill fw-light" to='/'><i class="bi bi-bell"></i></NavLink>
                        </li>
                    </ul>
                </div>
            </div>
        </nav>
        </div>
        <div className="container">
        <h1 className='accepttitle'>Acceptant Pharmacy Orders</h1>
        <div className="row justify-content-center ">
            
          <div className="col-md-9" style={{width:'100%'}}>
       
        <div className="row">
        <div>
      <table className="table table-striped">
        <thead>
          <tr>
            <th>Invoice Number</th>
            <th>Medicine</th>
            <th>Price</th>
            <th>Quantity</th>
            <th>Address</th>
          </tr>
        </thead>
        <tbody>
          {/* {Object.keys(AcceptPHorders).map((key) => (
            AcceptPHorders[key].medicines.map((medicine) => (
              <tr key={medicine.id}>
                <td>{key}</td>
                <td>{medicine.name_medicine}</td>
                <td>{medicine.price}</td>
                <td>{AcceptPHorders[key].quantety_request}</td>
                {AcceptPHorders[key].address &&( <td>{AcceptPHorders[key].address.Governorate_name}-{AcceptPHorders[key].address.Area_name}-{AcceptPHorders[key].address.street_name}</td>)}
              </tr>
            ))
          ))} */}
                </tbody>
              </table>
            </div>
          </div>
          </div>
        </div>
       </div>
      </div>
        )
  
      }
      return (
        <div className="onGo">
          <div className="si">
            {sidebaropen && <Sidebar />}
            </div>
            <div className="navv">
              <nav className="navbar navbar-expand-md ">
                <div className="container-xxl ">
              <Link className="navbar-brand " >
                  <button onClick={()=>{setsidebaropen(true)}} className="listbtn">
              <i class="bi bi-list list"></i>
              </button>
                <img id="imglogo"src={log}alt="Logo Image" /> 
                  <span id="GoPharme" className=" fw-bold">
                      GoPharme
                  </span>
              </Link>
              <button className="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#main-nav" aria-controls="main-nav" aria-expanded="false" aria-label="Toggle navigation">
                  <span className="navbar-toggler-icon"></span>
              </button>

              <div id="link" className="collapse navbar-collapse justify-content-end align-center">
                  <ul className="navbar-nav">
                  
                      <li className='nav-item'>
                                <NavLink className='nav-link text-light mx-2  rounded-pill fw-light' to='/profile'><i id="proic" class="bi bi-person-fill"></i></NavLink>
                            </li>
                      <li className="nav-item">
                      <NavLink className="nav-link text-light mx-2  rounded-pill fw-light" to='/'><i class="bi bi-bell"></i></NavLink>
                      </li>
                  </ul>
              </div>
          </div>
      </nav>
      </div>
      <div className="container">
      <h1 className='accepttitle'>Acceptant Pharmacy Orders</h1>
      <div className="row justify-content-center ">
          
        <div className="col-md-9" style={{width:'100%'}}>
     
      <div className="row">
      <div>
    <table className="table table-striped">
      <thead>
        <tr>
          <th>Invoice Number</th>
          <th>Medicine</th>
          <th>Price</th>
          <th>Quantity</th>
          <th>Address</th>
        </tr>
      </thead>
      <tbody>
        {Object.keys(AcceptPHorders).map((key) => (
          AcceptPHorders[key].medicines.map((medicine) => (
            <tr key={medicine.id}>
              <td>{key}</td>
              <td>{medicine.name_medicine}</td>
              <td>{medicine.price}</td>
              <td>{AcceptPHorders[key].quantety_request}</td>
              {AcceptPHorders[key].address &&( <td>{AcceptPHorders[key].address.Governorate_name}-{AcceptPHorders[key].address.Area_name}-{AcceptPHorders[key].address.street_name}</td>)}
            </tr>
          ))
        ))}
              </tbody>
            </table>
          </div>
        </div>
        </div>
      </div>
     </div>
    </div>
      )
      }

export default AcceptantOrderPh;
