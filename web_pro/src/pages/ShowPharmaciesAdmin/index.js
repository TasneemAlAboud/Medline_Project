import React, { useEffect } from 'react'
import { AppContext } from '../../AppContext';
import { useContext } from 'react';
import axios from 'axios';
import { NavLink,Link } from 'react-router-dom';
import AdminPharmacies from '../AdminPharmacies';
import Sidebar from '../../components/sidebar/Sidebar';
import log from '../../components/Assets/mid.png';
const ShowPharmaciesAdmin = () => {
    const {sidebaropen ,setsidebaropen}=useContext(AppContext);
    const {showFields ,setshowFields}=useContext(AppContext);
    const {IP ,setIP}=useContext(AppContext);
    const tokeen = JSON.parse(localStorage.getItem("userData"))
   const config = {
        headers: {
            "Accept": "application/json",
            'Authorization': `Bearer ${tokeen}`,
        }
    }
  return (

    <div>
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

                <div id="link" className="collapse navbar-collapse justify-content-end align-center" id="main-nav">
                    <ul className="navbar-nav">
                   
                        <li className='nav-item'>
                                <NavLink className='nav-link text-light mx-2  rounded-pill fw-light' to='/profileAdmin'><i id="proic" class="bi bi-person-fill"></i></NavLink>
                            </li>
                        <li className="nav-item">
                        <NavLink className="nav-link text-light mx-2  rounded-pill fw-light" to='/'><i class="bi bi-bell"></i></NavLink>
                        </li>
                       
                    </ul>
                </div>
            </div>
        </nav>
        </div>

        <AdminPharmacies/>
        </div>
  )
}

export default ShowPharmaciesAdmin