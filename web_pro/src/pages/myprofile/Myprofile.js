import React, {useContext } from 'react';
import { AppContext } from "../../AppContext";
import { useEffect } from 'react';
import axios from "axios";
import "./Myprofile.css"
import Navbar from '../../components/Navbar/index'
import Sidebar from '../../components/sidebar/Sidebar';
import { NavLink, Link} from 'react-router-dom';
import log from '../../components/Assets/mid.png';
import image1 from '../../components/Assets/HD-wallpaper-interior-pharmacy-cute-pharmacy.jpg'
const Myprofile = ()=> {
   
   
  const  tokeen = JSON.parse(localStorage.getItem("userData"))
  const  config = {
        headers: {
            "Accept": "application/json",
            'Authorization': `Bearer ${tokeen}`
        }
    }
   
  const{profile,setprofile}=useContext(AppContext);   
  const{IP,setIP}=useContext(AppContext);   

 useEffect(() => {
     if(localStorage.getItem("role")==3){
        axios.get(
            IP+"showPharmacyProfile",
            config
        ).then(response => {
            if (response.status === 200) {
                setprofile(response.data.pharmacy)
            }
            else {
            }
        }
    
        )
            .catch(function (error) {
            });
     }
   else{
    axios.get(
        IP+"ShowWarhouseProfile",
        config
    ).then(response => {
        if (response.status === 200) {
            setprofile(response.data.warehouse)
        }
        else {
        }
    }

    )
        .catch(function (error) {
        });
   }
 }, []) 

        const {sidebaropen ,setsidebaropen}=useContext(AppContext);

            return (
               
             <div className="homeprofile">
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
            
                
                    
                    <div className='profilee '>
                        <img id="proimg" src={image1}/>
                        <div id="emailpro" className=" card  col-lg-3 ">
                            <div className="card-body">
                                <div className="card-text fs-3 font-weight-light">
                                    <i className="bi bi-person-fill text-dark  "></i>
                                    {profile.role===3 &&(<span className='lead text-light'>   {profile.PhName}</span>)}
                                    {profile.role===2 &&(<span className='lead text-light'>   {profile.WaName}</span>)}
                                   <i id="pencil" className="bi bi-pencil-fill"></i>
                                </div>
                            </div>
                        </div>

                        <div id="emailpro" className="card shadow-lg  col-lg-3">
                            <div className="card-body">
                                <div   className="card-text fs-3 font-weight-light">
                                    <i className="bi bi-envelope-fill text-dark "></i>
                                    {profile.role===3 &&(<span className='lead text-light'>   {profile.email}</span>)}
                                    {profile.role===2 &&(<span className='lead text-light'>   {profile.email}</span>)}
                                    <i id="pencil" className="bi bi-pencil-fill"></i>
                                </div>
                            </div>
                        </div>

                        <div id="emailpro" className="card  shadow-lg  col-lg-3">
                            <div className="card-body">
                                <div className="card-text fs-3 font-weight-light">
                                <i class="bi-check-circle-fill"></i>
                                    {profile.role===3 &&(<span className='lead text-light'>   pharmacy</span>)}
                                    {profile.role===2 &&(<span className='lead text-light'>   Warehouse</span>)}
                                    <i id="pencil" className="bi bi-pencil-fill"></i>
                                </div>
                            </div>
                        </div>
                            
                        <div id="emailpro" className="card shadow-lg  col-lg-3">
                            <div className="card-body">
                                <div className="card-text fs-3 font-weight-light">
                                    <i className="bi bi-telephone-fill text-dark  "></i>
                                    {profile.role===3 &&(<span className='lead text-light'>   {profile.PhPhone}</span>)}
                                    {profile.role===2 &&(<span className='lead text-light'>   {profile.WaPhone}</span>)}
                                    <i id="pencil" className="bi bi-pencil-fill"></i>
                                </div>
                            </div>
                        </div>
                        </div>
                    </div>
                 
                  
        
            ) 
}

export default Myprofile
