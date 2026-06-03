import React, { useContext,useState }  from 'react';
import axios from 'axios';
import { NavLink,Link } from 'react-router-dom';
import { AppContext } from "../../AppContext";
import Sidebar from '../../components/sidebar/Sidebar'
import './index.css'
import log from '../../components/Assets/mid.png';

import { LoadingPagePay } from '../LoadingPagePay';

export const PaypagePh = () => {

    const [load,setload]=useState(false);
    const {sidebaropen ,setsidebaropen}=useContext(AppContext);
    const {Complain ,setComplain}=useContext(AppContext);
    const {Message ,setMessage}=useContext(AppContext);
    const {IP ,setIP}=useContext(AppContext);
   const tokeen = JSON.parse(localStorage.getItem("userData"))
   const config = {
        headers: {
            "Accept": "application/json",
            'Authorization': `Bearer ${tokeen}`,
        }
    }

 let formdata=new FormData();
  formdata.append('image',Complain)
 if(load===false){
    return (
    
        <div className='medicine'>
            <div className="si">
           {sidebaropen && <Sidebar />}
           </div>
        <div className="navv">
        <nav className="navbar navbar-expand-md ">
                <div className="container-xxl ">
    
                    <Link className="navbar-brand " >
                      
                    <img id="imglogo"src={log}alt="Logo Image" /> 
                        <span id="GoPharme" className=" fw-bold">
                            GoPharme
                        </span>
                    </Link>
                    <button className="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#main-nav" aria-controls="main-nav" aria-expanded="false" aria-label="Toggle navigation">
                        <span className="navbar-toggler-icon"></span>
                    </button>
    
                    <div id="link" className="collapse navbar-collapse justify-content-end align-center" id="main-nav">
                      
                    </div>
                </div>
            </nav>
            </div>
    
         
           <div className="container">
          <div className='row justify-content-center '>
          <h1 className='titlee'>Pay Page </h1>
          <p id="ppay">You must pay a 50.000 SP by cash mobile to number :(0963258741) and send us a picture of the notic payment clearly,please make sure the amount to pay until you are not payable agian!.</p>
          <input type="file"  onChange={(e)=>setComplain(e.target.files[0])} className="form-control"id="textarea" placeholder="Please send image for pay operation "></input>
          <button id="sendcom" className="btn btn-danger opacity-75 btn-lg  text-light" onClick={  e => {
                
                e.preventDefault();
                 if(localStorage.getItem("role")==3){
                    axios.post(
                        IP+"imagePayph",
                        formdata,
                        config
                      )
                      
                      .then(response => {
                        if(response.status===200){
                            axios.get(
                                IP+"AcceptPharma1/"+localStorage.getItem("id"),
                                config
                              )
                              
                              .then(response => {
                                if(response.status ===200){
                                  localStorage.setItem("state2",JSON.stringify("accept"))
                               
                                  setload(true)
                                setMessage(response.data.message)
                                }
                                else{
                              }
                                 
                                 
                              }).catch(function (error) {
                                  });
                        }
                        else{
                      }
                         
                         
                      }).catch(function (error) {
                          });
                 }
                 else if(localStorage.getItem('role')==2){
                    axios.post(
                        IP+"imagePaywa",
                        formdata,
                        config
                      )
                      
                      .then(response => {
                        // access response.data in order to check formcarry response
                        if(response.status===200){
                            axios.get(
                                IP+"AcceptWarehouse1/"+localStorage.getItem("id"),
                                config
                              )
                              
                              .then(response => {
                                // access response.data in order to check formcarry response
                                if(response.status===200){
                                  localStorage.setItem("state2",JSON.stringify("accept"))
                                 
                                 setload(true)
                                setMessage(response.data.message)
                                }
                                else{
                              }
                                 
                                 
                              }).catch(function (error) {
                                  });
                        }
                        else{
                      }
                         
                         
                      }).catch(function (error) {
                          });
                 }
                        
    
          }} > Send </button>
          </div>
         
          </div>
          </div>
         
      )
 }
 else if(load===true){
    return (
    
        <div className='medicine'>
            <div className="si">
           {sidebaropen && <Sidebar />}
           </div>
        <div className="navv">
        <nav className="navbar navbar-expand-md ">
                <div className="container-xxl ">
    
                    <Link className="navbar-brand " >
                      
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
                        
                        <li className="nav-item">
                            <NavLink className="nav-link text-light mx-2  rounded-pill fw-light" to='/'>About Us</NavLink>
                            </li>
                            <li className='nav-item'>
                                <NavLink className='nav-link text-light mx-2  rounded-pill fw-light' to='/login'>Team</NavLink>
                            </li>
                            <li className='nav-item'>
                                <NavLink className='nav-link text-light mx-2  rounded-pill fw-light' to='/signup'>Contact</NavLink>
                            </li>
                            <li className="nav-item">
                            <NavLink className="nav-link text-light mx-2  rounded-pill fw-light" to='/'><i class="bi bi-bell"></i></NavLink>
                            </li>
                        </ul>
                    </div>
                </div>
            </nav>
            </div>
    <LoadingPagePay/>
         
          </div>
         
      )
 }
 
}
