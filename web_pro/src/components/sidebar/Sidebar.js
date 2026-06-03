import "./Sidebar.css";
import React, { useContext } from "react";
import { Link } from "react-router-dom";
import axios from "axios";
import log from '../../components/Assets/mid.png';
import { AppContext } from "../../AppContext";
import API_BASE from '../../api';
const  Sidebar =()=>{
    const {sidebaropen ,setsidebaropen}=useContext(AppContext);
//   const {role ,updaterole}=useContext(AppContext);
//   function handleClick(name){
    
//         updateContent(name)
    
    
//   }
//   function handleClick1(role){
    
//     updaterole(role)


// }
//   const state={
//       role:''
//   }
  
 const tokeen = JSON.parse(localStorage.getItem("userData"));
 const config = {
      headers: {
          "Accept": "application/json",
          'Authorization': `Bearer ${tokeen}`
      }
  }
 
    //  useEffect(() => {
//         fetchdata();
//      }, []);
   

//   const fetchdata=()=> {
     
//       // const id = response.data.user.id

//       axios.get(
//           "http://127.0.0.1:8000/api/show_profile",
//           config
//       ).then(response => {
//           if (response.status === 200) {
//               
//               
//               handleClick1(response.data.data[0].name);
//               
//               state.role=response.data.data[0].name
//               
//               
            
//           }
//           else {
//               
//           }
//       }

//       )
//           .catch(function (error) {
//               
//           });
//   }
//  
//  
//     return role==='admin' ?
if(localStorage.getItem("role")==3){
    return  (
        <div className="sidebar-responsive"    id="sidebar">
        <div className="sidebar__title">
            <div className="sidebar__img">
                <img id="imglogo2"src={log}alt="Logo Image" />
                <h1> Go Pharme </h1>
               <button onClick={()=>{setsidebaropen(false)}} className="close"> <i className="bi bi-x-circle-fill "></i></button>
                 
            </div>
            
            <i className="fa fa-items" id="sidebarIcon" ></i>
        </div>
        <div className="sidebar__menu">
            <div className="sidebar__link">
                <i className="bi bi-house-door-fill"></i>
                <Link to="/homepharmacy">Home</Link>
            </div>
            <div className="sidebar__link">
                <i className="bi bi-bag-fill"></i>
              <Link to="/showmedicine" >My Medicines</Link>
            </div>
            <div className="sidebar__link">
                <i className="bi bi-cart-fill"></i>
              <Link to="/ongoingordersuser">Users Orders</Link>
            </div>
            <div className="sidebar__link">
                <i className="bi bi-cart-fill"></i>
              <Link to="/ongoingorders">On-Going Orders</Link>
            </div>
            
            <div className="sidebar__link">
                <i className="bi bi-cart-fill"></i>
              <Link to="/acceptantorders">Acceptant Orders</Link>
            </div>
            <div className="sidebar__link">
                <i className="bi bi-cart-fill"></i>
              <Link to="/cart"   onClick={e=>{
                axios.get(
                  `${API_BASE}create_bill_pharma`,
                  config
                 ).catch(function (error) {
                          console.error(error);
                      });
              }}>My Cart</Link>
            </div>
            <div className="sidebar__link">
                <i className="bi bi-person-fill"></i>
              <Link to="/profile">My Profile</Link>
            </div>
            <div className="sidebar__link">
                <i className="bi bi-question-circle-fill"></i>
                <Link to="/complaints" > Complaints </Link>
            </div>
          
            <div className="sidebar__link">
                <i className="bi bi-info-circle-fill"></i>
                <Link to="/main">About Us</Link>
            </div>
           
         
            <div className="sidebar__logout">
                <i className="bi bi-box-arrow-left"></i>
                <Link to="/home" onClick={()=>{ localStorage.clear(); }} to="/">Log out</Link>
            </div>
        </div>
        </div>
         )
}

   else if(localStorage.getItem("role")==2) {
    return  (
        <div className="sidebar-responsive"    id="sidebar">
        <div className="sidebar__title">
            <div className="sidebar__img">
                <img id="imglogo2"src={log}alt="Logo Image" />
                <h1> Go Pharme </h1>
               <button onClick={()=>{setsidebaropen(false)}} className="close"> <i className="bi bi-x-circle-fill "></i></button>
                 
            </div>
            
            <i className="fa fa-items" id="sidebarIcon" ></i>
        </div>
        <div className="sidebar__menu">
            <div className="sidebar__link">
                <i className="bi bi-house-door-fill"></i>
                <Link to="/homepharmacy">Home</Link>
            </div>
            <div className="sidebar__link">
                <i className="bi bi-bag-fill"></i>
              <Link to="/showmedicine" >My Medicines</Link>
            </div>
            <div className="sidebar__link">
                <i className="bi bi-cart-fill"></i>
              <Link to="/ongoingorderswa">On-Going Orders</Link>
            </div>
            
            <div className="sidebar__link">
                <i className="bi bi-cart-fill"></i>
              <Link to="/acceptantorderwa">Acceptant Orders</Link>
            </div>
            <div className="sidebar__link">
                <i className="bi bi-person-fill"></i>
              <Link to="/profile">My Profile</Link>
            </div>
            <div className="sidebar__link">
                <i className="bi bi-question-circle-fill"></i>
                <Link to="/complaints" > Complaints </Link>
            </div>
          
            <div className="sidebar__link">
                <i className="bi bi-info-circle-fill"></i>
                <Link to="/main">About Us</Link>
            </div>
           
         
            <div className="sidebar__logout">
                <i className="bi bi-box-arrow-left"></i>
                <Link to="/home" onClick={()=>{ localStorage.clear(); }} to="/">Log out</Link>
            </div>
        </div>
        </div>
         )
}
    

//The Role Is Admin:
        else if(localStorage.getItem("role") ==0) return (
            <div className="sidebar-responsive"    id="sidebar">
        <div className="sidebar__title">
            <div className="sidebar__img">
                <img id="imglogo2"src={log}alt="Logo Image" />
                <h1> Go Pharme </h1>
               <button onClick={()=>{setsidebaropen(false)}} className="close"> <i className="bi bi-x-circle-fill "></i></button>
                 
            </div>
            
            <i className="fa fa-items" id="sidebarIcon" ></i>
        </div>
        <div className="sidebar__menu">
            <div className="sidebar__linkkk">
                <i className="bi bi-house-door-fill"></i>
                <Link to="/homepharmacy">Home</Link>
            </div>
            <div className="sidebar__linkkk">
                <i className="bi bi-bag-fill"></i>
              <Link to="/adminpharmacies" >Pharmacies</Link>
            </div>
            <div className="sidebar__linkkk">
                <i className="bi bi-bag-fill"></i>
              <Link to="/adminwarehouses" >Warehouses</Link>
            </div>
            <div className="sidebar__linkkk">
                <i className="bi bi-cart-fill"></i>
              <Link to="/pharmacieslicenses">Pharmacies License</Link>
            </div>
            <div className="sidebar__linkkk">
                <i className="bi bi-cart-fill"></i>
              <Link to="/showpayph">Pharmacies Payment</Link>
            </div>
            <div className="sidebar__linkkk">
                <i className="bi bi-cart-fill"></i>
              <Link to="/warehouseslicenses">Warehouses License</Link>
            </div>
            <div className="sidebar__linkkk">
                <i className="bi bi-cart-fill"></i>
              <Link to="/showpaywa">Warehouses Payment</Link>
            </div>
            <div className="sidebar__linkkk">
                <i className="bi bi-cart-fill"></i>
              <Link to="/cvdriver">CV Driver</Link>
            </div>
            <div className="sidebar__linkkk">
                <i className="bi bi-cart-fill"></i>
              <Link to="/complain">Complaints</Link>
            </div>
            <div className="sidebar__linkkk">
                <i className="bi bi-person-fill"></i>
              <Link to="/profileAdmin">My Profile</Link>
            </div>
            <div className="sidebar__logout">
                <i className="bi bi-box-arrow-left"></i>
                <Link to="/home" onClick={()=>{ localStorage.clear(); }} to="/">Log out</Link>
            </div>
        </div>
        </div>
        )
        
             
 }
 
 



export default Sidebar;