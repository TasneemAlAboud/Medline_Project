import React from 'react'
import { NavLink,Link } from 'react-router-dom'
import './index.css'
import log from '../../components/Assets/mid.png';

export const LoadingPage = () => {
    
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

                <div id="link" className="collapse navbar-collapse justify-content-end align-center">
                    <ul className="navbar-nav">
                   
                    </ul>
                </div>
            </div>
        </nav>

   
     <div className="container">
    <div className='loadingpage-content'>
    <h1 className='title'>Your information has been successfully reported!</h1>
      <p>Please wait until your information is confirmed,The message appears when the system manager of verifying the your information send to us,so please observe your gmail to inform you the result of the process.</p>
      <NavLink id="ok" to="/login"   className='btn opacity-hover'>OK</NavLink>
    </div>
    </div>
    </div>
  )
}
