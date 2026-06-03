import React from 'react'
import { AppContext } from '../../AppContext';
import { useContext } from 'react';
import { NavLink,Link } from 'react-router-dom';
import AdminPharmacies from '../AdminPharmacies';
import Sidebar from '../../components/sidebar/Sidebar';
import log from '../../components/Assets/mid.png';
import AdminWarehouses from '../AdminWarehouses';
const ShowWarehousesAdmin = () => {
    const {sidebaropen ,setsidebaropen}=useContext(AppContext);
    const {showFields ,setshowFields}=useContext(AppContext);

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
                        {/* <li className='nav-item'>
                            <NavLink className='nav-link text-light mx-2  rounded-pill fw-light' to='/profile'> <img id="prof"width="30px" src={avatar} alt="avatar"/></NavLink>
                        </li> */}
                        
                        
                        {/* <li>
            <NavLink className='nav-link text-light mx-2 border  border-3 rounded-pill fw-light' to='/create'>Create Event</NavLink>
        </li> */}

                        {/* <li>
            <NavLink className='nav-link text-light mx-2 border  border-3 rounded-pill fw-light' to='/delete'>Delete Event</NavLink>
        </li> */}

                        {/* <li>
            <NavLink className='nav-link text-light mx-2 border  border-3 rounded-pill fw-light' to='/update'>Update Event</NavLink>
        </li> */}

                        {/* <li>
            <NavLink className='nav-link text-light mx-2 border  border-3 rounded-pill fw-light' to='/show'>Show Event</NavLink>
        </li> */}
                    </ul>
                </div>
            </div>
        </nav>
        </div>

        <AdminWarehouses/>
        </div>
  )
}

export default ShowWarehousesAdmin