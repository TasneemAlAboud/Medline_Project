import React, { useContext, useState,useEffect }  from 'react'
import { NavLink,Link } from 'react-router-dom';
import { Button} from "react-bootstrap";
import { AppContext } from "../../AppContext";
import axios from 'axios';
import Sidebar from '../../components/sidebar/Sidebar'
import { Card } from 'react-bootstrap';
import './index.css'
import log from '../../components/Assets/mid.png';
import img1 from '../../components/Assets/license.jfif'

export const PayWaImages = () => {
  
    const {sidebaropen ,setsidebaropen}=useContext(AppContext);
    const {IP ,setIP}=useContext(AppContext);
    const [payWaimages,setpayWaimages ] = useState([]);
 const {acceptantshowpaywa, setacceptantshowpaywa} = useContext(AppContext);
 const {deletedshowpaywa, setdeletedshowpaywa} = useContext(AppContext);
 
    const tokeen = JSON.parse(localStorage.getItem("userData"))
    const config = {
         headers: {
             "Accept": "application/json",
             'Authorization': `Bearer ${tokeen}`,
         }
     }
    useEffect(() => {
     
          axios.get(
              IP+"showPayWA",
              config
             ).then(res=>    {
              if(res.status){
                  setpayWaimages(res.data[0]);
              }else{
              }
                 
                 
              }).catch(function (error) {
                  });     
    },[]);
    const Acceptlicense = (itemId) => {
      axios.get(
        IP+"AcceptWarehouse2/"+itemId,
        config
       ).then(res=>    {
        if(res.status===200){
         
            const updatedLicenses = payWaimages.filter(item => item.id == itemId);
            setacceptantshowpaywa(updatedLicenses);
        }else{
        }
           
           
        }).catch(function (error) {
            });
    
  const updatedLicenses = payWaimages.filter(item => item.id !== itemId);
  setpayWaimages(updatedLicenses);
     
    };
 // Function to remove item from cart
 const removeFromPharmaciesLicenses = (itemId) => {
  axios.get(
    IP+"notAcceptWarehouse2/"+itemId,
    config
   ).then(res=>    {
    if(res.status){
        const updatedLicenses = payWaimages.filter(item => item.id == itemId);
        setdeletedshowpaywa(updatedLicenses);

    }else{
    }
       
       
    }).catch(function (error) {
        });

  const updatedLicenses = payWaimages.filter(item => item.id !== itemId);
  setpayWaimages(updatedLicenses);
};

const handleDownloadImage = (img) => {
    axios.post(
        IP+"download",
        {file_path: img},
        config
       ).then(res=>    {
        if(res.status){
        }else{
        }
           
           
        }).catch(function (error) {
            });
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

                <div id="link" className="collapse navbar-collapse justify-content-end align-center">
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
      <h1 className='titleM'>Paymant Images For Warehouses</h1>
      <NavLink id="btaccept" className="btn btn-success opacity-125 btn-lg w-20  text-light" to="AcceptantPaymentIamgesWa">Acceptant Payments</NavLink>
      <NavLink id="btdelete" className="btn btn-danger opacity-125 btn-lg w-20  text-light"to="DeletedPaymentImagesWa" >Deleted Payments</NavLink>
      {payWaimages.map((license, index) => (
      <Card id="carrd" className="my-4">License {index+1}
        <Card.Body id="cardbody">
            <div key={index}>
                 <img id="imagemedicine" src={`http://localhost:8000/storage/${(license.image).replace(/["]/g, '')}`}/>
                 <Button variant="success" style={{marginLeft:"420px",marginRight:"5px",marginTop:"50px"}} onClick={()=>Acceptlicense(license.id_warehouse)}>Accept</Button>
                <Button variant="danger" style={{ marginRight:"5px",marginTop:"50px"}} onClick={() => removeFromPharmaciesLicenses(license.id_warehouse)}>Delete</Button>
                <Button variant="primary" style={{ marginRight:"5px",marginTop:"50px"}} onClick={()=>handleDownloadImage(license.image)}>Download</Button>
            </div>
          
          </Card.Body>
          </Card>
          ))}

     
      </div>
      </div>
      </div>
    
     
  )
}
export default PayWaImages