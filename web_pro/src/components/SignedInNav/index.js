
import React, { Component } from 'react';
import { Link, NavLink } from 'react-router-dom';
import axios from "axios";
import "./index.css"


class SignedInNavbar extends Component {
    constructor(props) {
        super(props)
         this.state = {
           
        }
    }

 tokeen = JSON.parse(localStorage.getItem("userData"))
        config = {
        headers: {
            "Accept": "application/json",
            'Authorization': `Bearer ${this.tokeen}`
        }
    }

handleLogout = e => {
    
      localStorage.clear();
     
    //   axios.post(
    //     "http://127.0.0.1:8000/api/logout",
    //     this.config
    // ).then (response => {
    //     
    //     if(response.status===200){
    //         
         
            
    //     }
    // })
    //     .catch(function (error) {
    //             
    //         });
    //     e.preventDefault();

} 

    render(){
        // 
        return(
            <nav className="navbar navbar-expand-md bg-dark  border-bottom border-secondary border-3 shadow-lg">
    <div className="container-xxl ">

    <Link className="navbar-brand" to='/'>
    <i id="folder" class="bi bi-folder mx-3 "></i>
        <span className="text-light fw-bold">
        File Management System
        </span>
    </Link>
    {/* <span className='text-light display-6 w-30 px-2'>
           
           <Link className="text-light fw-light btn btn-outline-dark" to='/profile'> <i id="profile"  className="bi bi-person-circle "></i></Link>
       </span> */}

    <button className="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#main-nav" aria-controls="main-nav" aria-expanded="false" aria-label="Toggle navigation">
        <span className="navbar-toggler-icon"></span>
    </button>

    <div className="collapse navbar-collapse justify-content-end align-center" id="main-nav">
        <ul className="navbar-nav">
        <li className="nav-item">
        <NavLink className="nav-link text-light mx-2 border  border-3 rounded-pill fw-light" to='/users'>Users</NavLink>
        </li>
        <li className="nav-item">
        <NavLink className="nav-link text-light mx-2 border  border-3 rounded-pill fw-light" to='/reports'>Reports</NavLink>
        </li>
          
        <li id="log" className="nav-item">
        {/* <NavLink className="nav-link text-light mx-2 border  border-3 rounded-pill fw-light"> */}
         <Link to="/" onClick={this.handleLogout} className='nav-link text-light mx-2 border  border-3 rounded-pill bg-dark fw-light'>Logout</Link>
            
            {/* </NavLink> */}
        </li>
        </ul>
    </div>
    </div>
</nav>
        )

    }
}

export default SignedInNavbar;