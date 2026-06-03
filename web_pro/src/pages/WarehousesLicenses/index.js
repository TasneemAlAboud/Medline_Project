import React, { useContext, useState, useEffect } from 'react'
import { NavLink, Link } from 'react-router-dom';
import { Button, Card } from 'react-bootstrap';
import { AppContext } from "../../AppContext";
import axios from 'axios';
import Sidebar from '../../components/sidebar/Sidebar'
import './index.css'
import log from '../../components/Assets/mid.png';
import img1 from '../../components/Assets/license.jfif'
import img2 from '../../components/Assets/license.jfif'
import img3 from '../../components/Assets/license.jfif'
export const WarehouseLicenses = () => {
    const { sidebaropen, setsidebaropen } = useContext(AppContext);
    const { AcceptantWarehouseLicenses, setAcceptantWarehouseLicenses } = useContext(AppContext);
    const { deletedWarehouseLicenses, setdeletedWarehouseLicenses } = useContext(AppContext);
    const { IP } = useContext(AppContext);
    const [WarehouseLicenses, setWarehouseLicenses] = useState([]);

    const tokeen = JSON.parse(localStorage.getItem("userData"))
    const config = {
         headers: {
             "Accept": "application/json",
             'Authorization': `Bearer ${tokeen}`,
         }
     }
    useEffect(() => {
      // الشيفرة التي تريد تنفيذها عند تحميل المكون
     
          axios.get(
              IP+"showAllNotYetDeterminedWarehouse",
              config
             ).then(res=>    {
              if(res.status){
                  setWarehouseLicenses(res.data.info_warehouse);
              //    
              }else{
              }
                 
                 
              }).catch(function (error) {
                  });
      
  
        
    
         
    },[]);
    const Acceptlicense = (itemId,e) => {
    
      axios.get(
        IP+"AcceptWarehouse/"+itemId,
        config
       ).then(res=>    {
        if(res.status){
            const updatedLicenses = WarehouseLicenses.filter(item => item.id == itemId);
            setAcceptantWarehouseLicenses(updatedLicenses);
            axios.get(
              IP+"showAllNotYetDeterminedWarehouse",
              config
             ).then(res=>    {
              if(res.status){
                  setWarehouseLicenses(res.data.info_warehouse);
              //    
              }else{
              }
                 
                 
              }).catch(function (error) {
                  });
      
       
        //    
        }else{
        }
           
           
        }).catch(function (error) {
            });
    
     
    };
 // Function to remove item from cart
 const removeFromWarehouseLicenses = (itemId) => {
  axios.get(
    IP+"notAcceptWarehouse/"+itemId,
    config
   ).then(res=>    {
    if(res.status){
        const updatedLicenses = WarehouseLicenses.filter(item => item.id == itemId);
        setdeletedWarehouseLicenses(updatedLicenses);
        axios.get(
          IP+"showAllNotYetDeterminedWarehouse",
          config
         ).then(res=>    {
          if(res.status){
              setWarehouseLicenses(res.data.info_warehouse);
          //    
          }else{
          }
             
             
          }).catch(function (error) {
              });
  
    //    
    }else{
    }
       
       
    }).catch(function (error) {
        });

  const updatedLicenses = WarehouseLicenses.filter(item => item.id !== itemId);
  setWarehouseLicenses(updatedLicenses);
};

const handleDownloadImage = (certificate) => {
  // Create a link element
  const link = document.createElement('a');
  link.href = certificate;
  link.download = certificate; // Set the file name
  document.body.appendChild(link);
  link.click();
  document.body.removeChild(link);
};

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
       
   
        <div className="container">
      <div className='row justify-content-start mediciine-content'>
      <h1 className='titleM'>Warehouse Licenses</h1>
      <NavLink id="btaccept" className="btn btn-success opacity-125 btn-lg w-20  text-light" to="AcceptantWaLicenses">Acceptant Licenses</NavLink>
      <NavLink id="btdelete" className="btn btn-danger opacity-125 btn-lg w-20  text-light"to="DeletedWaLicenses" >Deleted Licenses</NavLink>
      {WarehouseLicenses.map((item, index) => (
      <Card id="carrd" className="my-4">License {index+1}
        <Card.Body id="cardbody">
            <div key={index}>
             
            <img id='imagemedicine' src={img1} />
                 
                 <Card.Title id=""  style={{marginRight:"360px",paddingTop:"50px"}}> {item.WaName}</Card.Title>
                  <Card.Text id="" style={{marginRight:"350px"}}>email: {item.email}</Card.Text>
                 <Button variant="success" style={{marginLeft:"420px",marginRight:"5px"}}  onClick={()=>Acceptlicense(item.id)}>Accept</Button>
                <Button variant="danger" style={{ marginRight:"5px"}} onClick={() => removeFromWarehouseLicenses(item.id)}>Delete</Button>
                <Button variant="primary" style={{ marginRight:"5px"}} onClick={()=>handleDownloadImage(item.Certificate)}>Download</Button>
            </div>
          
          </Card.Body>
          </Card>
          ))}

     
      </div>
      </div>
       
     
       
      </div>
    
     
  )
}
export default WarehouseLicenses