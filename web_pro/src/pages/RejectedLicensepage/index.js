import React from 'react'
import Navbar from '../../components/Navbar'
import { NavLink,Link } from 'react-router-dom'
import './index.css'
import loading from '../../components/Assets/pngtree-green-registration-success-icon-free-material-image_2281138.jpg'
import log from '../../components/Assets/mid.png';
import avatar from '../../components/Assets/avatar.png'
export const RejectedLicensepage = () => {
  return (
    <div className='loadingpage'>
     <nav className="navbar navbar-expand-md ">
            <div className="container-xxl ">

                <Link className="navbar-brand " to='/'>
               
                <img id="imglogo"src={log}alt="Logo Image" /> 
                    <span id="GoPharme2" className=" fw-bold">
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

   
     <div className="container">
    <div className='loadingpage-content'>
      {/* <img id='imgload' src={loading}/> */}
    <h1 className='title'>Your License has been declind!</h1>
      <p>Please Send a valid License certificate and try again.</p>
      <NavLink id="ok" to="/login"   className='btn opacity-hover'>OK</NavLink>
    </div>
    </div>
    </div>
  )
}
