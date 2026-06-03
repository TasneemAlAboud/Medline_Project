import React, { useContext, useState,useEffect }  from 'react'
import { NavLink,Link } from 'react-router-dom';
import { Button } from "react-bootstrap";
import { AppContext } from "../../AppContext";
import axios from 'axios';
import Sidebar from '../../components/sidebar/Sidebar'
import { Col,Row } from 'react-bootstrap';
import { Card } from 'react-bootstrap';
import './index.css'
import log from '../../components/Assets/mid.png';
import image1 from '../../components/Assets/1a.jfif';

export const NonAcceptUsersOrders = () => {

    const {sidebaropen ,setsidebaropen}=useContext(AppContext);
    const {IP ,setIP}=useContext(AppContext);
    const [NonAcceptUsersOrders, setNonAcceptUsersOrders] = useState([]);
   const tokeen = JSON.parse(localStorage.getItem("userData"))
   const config = {
        headers: {
            "Accept": "application/json",
            'Authorization': `Bearer ${tokeen}`,
        }
    }
  useEffect(e=> {

       axios.get(
           IP+"ShowBillnotAccepectbyPharma",
           config
          ).then(res=>    {
           if(res.status===200){
               setNonAcceptUsersOrders(res.data.data);
           }else{
           }
                          
           }).catch(function (error) {
               });        
     },[]);
if(NonAcceptUsersOrders){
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
          <div className='row justify-content-start '>
          <h1 className='ongo'>Non Accept Users Orders</h1>
         
          <div className="row justify-content-center ">
                    
          <div className="col-md-9" style={{width:'100%'}}>
       
        <div className="row">
            <div className="">
      {NonAcceptUsersOrders.map((item, index) => (
        <Card id="carrd" className="my-4" key={index} style={{ width: '70rem' }}>
          <Card.Body>
            <Card.Title>Bill ID: {item.Bill_ID}</Card.Title>
            <Button variant="danger" className="delete-btn" >Deleted</Button>
            <Card.Text>
          {item.data.Address_user && (<div className="">{item.data.Address_user.map(Add=>(
                       <p>Address: {Add.Governorate_name} - {Add.Area_name} - {Add.street_name}</p>
                  )
                     
                 )}
                 </div>)} 
              <p>Medicines:</p>
              <Row>
                {item.data.medicine.map((medicine, index) => (
                  <Col   key={index} xs={6} sm={6} md={2}>
                    <Card  className="medicine-card">
                      <Card.Img id="imgcard" variant="top" src={image1} alt={medicine.name_medicine} />
                      <Card.Body id="bodycard">
                        <Card.Title id="tit">Name: {medicine.name_medicine}</Card.Title>
                        <Card.Text id="txt">
                          <p id="Comtxt">Company: {medicine.name_company}</p>
                          <p id="Quantxt">Quantity: {item.quantety_request[index]}</p>
                        </Card.Text>
                      </Card.Body>
                    </Card>
                  </Col>
                ))}
              </Row>
            </Card.Text>
          </Card.Body>
        </Card>
      ))}
    </div>
          </div>
          </div>       
          </div>
          </div>
          </div>
          </div>
         
      )
}
else{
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
          <div className='row justify-content-start '>
          <h1 className='ongo'>Non Accept Users Orders</h1>
         
          <div className="row justify-content-center ">
                    
          <div className="col-md-9" style={{width:'100%'}}>
       
        <div className="row">
            <div className="">
     
    </div>
          </div>
          </div>       
          </div>
          </div>
          </div>
          </div>
         
      )
}

}
export default NonAcceptUsersOrders