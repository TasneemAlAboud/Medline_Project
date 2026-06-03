import React, { useContext } from 'react';
import 'bootstrap/dist/css/bootstrap.min.css';
import { AppContext } from '../../AppContext';
import { Card } from 'react-bootstrap';
import { ListGroup,ListGroupItem } from 'react-bootstrap';
import { Row, Col } from 'react-bootstrap';
import { useEffect } from 'react';
import { NavLink,Link } from 'react-router-dom';
import axios from 'axios';
import Sidebar from '../../components/sidebar/Sidebar';
import { Button } from 'react-bootstrap';
import log from '../../components/Assets/mid.png';
import image1 from '../../components/Assets/1a.jfif';
import './index.css'
const OnGoingOrdersUser = () => {
  
    const sttt={
      data: [
          {
              "Bill ID": 3,
              "data": {
                  "Bill ID": 3,
                  "medicine": [{id:"2",price:"1111",quantety:"300",name_medicine:"aff",name_company:"aff"}],
                  "rasheta user": [],
                  "Address user": []
              }
          },
          {
              "Bill ID": 4,
              "data": {
                  "Bill ID": 4,
                  "medicine": [],
                  "rasheta user": [],
                  "Address user": []
              }
          }
      ]
  }
  const s=sttt;
    const{ongoingorders,setongoingorders}=useContext(AppContext);
    const {sidebaropen ,setsidebaropen}=useContext(AppContext);
    const {IP ,setIP}=useContext(AppContext);

    const tokeen = JSON.parse(localStorage.getItem("userData"))
    const config = {
         headers: {
             "Accept": "application/json",
             'Authorization': `Bearer ${tokeen}`,
         }
     }
   useEffect(e=> {

        axios.get(
            IP+"ShowBillNotYetDeterminedbyPharma",
            config
           ).then(res=>    {
            if(res.status===200){ 
                setongoingorders(res.data.data);
            }else{
            }
                   
            }).catch(function (error) {
                });
           
      },[]);
      if(ongoingorders){
        return (
          <div className="onGo">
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
            <h1 className='accepttitle'>On Going Users Orders</h1>
            <NavLink id="bttaccept" className="btn btn-success opacity-125 btn-lg w-20  text-light" to="AcceptantOrderUsers">Acceptant Orders</NavLink>
            <NavLink id="bttdelete" className="btn btn-danger opacity-125 btn-lg w-20  text-light"to="DeletedOrderUsers" >Deleted Orders</NavLink>
            <div className="row justify-content-center ">
                
              <div className="col-md-9" style={{width:'100%'}}>
           
            <div className="row">
            <div>

         <div className="">
            
  {ongoingorders.map((item, index) => (
     
    <Card id="carrd" className="my-4" key={index} style={{ width: '70rem' }}>
      <Card.Body>
        <Card.Title>Bill ID: {item.Bill_ID}</Card.Title>
        <Button variant="danger" className="delete-btn"  onClick={ e => {
                   
                   e.preventDefault();
                
                     axios.get(
                         IP+"notAcceptbillUserBypharma/"+item["Bill_ID"],
                         config
                       )
                       
                       .then(response => {
                         if(response.status===200){
                         axios.get(
                            IP+"ShowBillNotYetDeterminedbyPharma",
                            config
                           ).then(res=>    {
                            if(res.status===200){ 
                                setongoingorders(res.data.data);
                            }else{
                            }
                                   
                            }).catch(function (error) {
                                });
                        
                         }
                         else{
                       }
                          
                          
                       }).catch(function (error) {
                           });
           
             }}>Delete</Button>
        <Button variant="success" className="accept-btn" onClick={ e => {
                   
                   e.preventDefault();
                
                     axios.get(
                         IP+"AcceptbillUserBypharma/"+item["Bill_ID"],
                         config
                       )
                       
                       .then(response => {
                         if(response.status===200){
                         axios.get(
                            IP+"ShowBillNotYetDeterminedbyPharma",
                            config
                           ).then(res=>    {
                            if(res.status===200){ 
                                setongoingorders(res.data.data);
                            }else{
                            }
                                   
                            }).catch(function (error) {
                                });
                        
                         }
                         else{
                       }
                          
                          
                       }).catch(function (error) {
                           });
       
             }}>Accept</Button>
        <Card.Text>
        
        <div className="">{item.data.Address_user.map(Add=>(
                   <p>Address: {Add.Governorate_name} - {Add.Area_name} - {Add.street_name}</p>
              )
                 
             )}
             </div>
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
            <div className="onGo">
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
              <h1 className='accepttitle'>On Going Users Orders</h1>
            <NavLink id="bttaccept" className="btn btn-success opacity-125 btn-lg w-20  text-light" to="AcceptantOrderUsers">Acceptant Orders</NavLink>
            <NavLink id="bttdelete" className="btn btn-danger opacity-125 btn-lg w-20  text-light"to="DeletedOrderUsers" >Deleted Orders</NavLink>
  
            </div>
            </div>
            )    
    }
    
}

export default OnGoingOrdersUser;
