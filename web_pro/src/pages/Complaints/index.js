import React, { useContext }  from 'react';
import axios from 'axios';
import { NavLink,Link } from 'react-router-dom';
import { AppContext } from "../../AppContext";
import Sidebar from '../../components/sidebar/Sidebar'
import './index.css'
import log from '../../components/Assets/mid.png';

export const Complaints = () => {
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

  return (
    
    <div className='medicine'>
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
      <div className='row justify-content-center '>
      <h1 className='titlee'>Complaints </h1>
      <textarea  onChange={()=>setComplain( document.getElementById('textarea'))} className="form-control"id="textarea" placeholder="write your complain"></textarea>
      <button id="sendcom" className="btn btn-danger opacity-75 btn-lg  text-light" onClick={  e => {
          
                e.preventDefault();
                  axios.post(
                      IP+"add_complaintPh",
                      {description:Complain.value,category_user:'pharma'},
                      config
                    ).then(response => {
                      if(response.status===200){
                      setMessage(response.data.message)
                      }
    
                      else{
                      }
                       
                    }).catch(function (error) {
                        });
            
            
                     }} > Send </button>
         </div>

      {Message && (  <p id="msgC">{Message}</p>  )}
      
      </div>
      </div>
     
  )
}
