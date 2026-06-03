import React, { useContext, useState,useEffect }  from 'react'
import { NavLink,Link } from 'react-router-dom';
import { Button } from "react-bootstrap";
import { AppContext } from "../../AppContext";
import axios from 'axios';
import Sidebar from '../../components/sidebar/Sidebar'
import { Card } from 'react-bootstrap';
import './index.css'
import log from '../../components/Assets/mid.png';
import img1 from '../../components/Assets/license.jfif'
import img2 from '../../components/Assets/license.jfif'
import img3 from '../../components/Assets/license.jfif'

export const CVDriver = () => {

    const {sidebaropen ,setsidebaropen}=useContext(AppContext);
    const {IP ,setIP}=useContext(AppContext);

    const [CVdriver, setCVdriver] = useState([
        {id:1,Certificate:img1},
        {id:2,Certificate:img2},
        {id:3,Certificate:img3}, 
         ]);

    const{AcceptantCvDriverLicenses,setAcceptantCvDriverLicenses}=useContext(AppContext);
    const{deletedCvDriverLicenses,setdeletedCvDriverLicenses}=useContext(AppContext);

    const tokeen = JSON.parse(localStorage.getItem("userData"))
    const config = {
         headers: {
             "Accept": "application/json",
             'Authorization': `Bearer ${tokeen}`,
         }
     }
    useEffect(() => {
     
          axios.get(
              IP+"showAllNotYetDeterminedDriver",
              config
             ).then(res=>    {
              if(res.status){
                  setCVdriver(res.data.info_driver);
              }else{
              }
                 
              }).catch(function (error) {
                  });
      
        },[]);

    const AcceptCV= (itemId,e) => {
    
      axios.get(
        IP+"AcceptDriver/"+itemId,
        config
       ).then(res=>    {
        if(res.status){
         
            const updatedLicenses = CVDriver.filter(item => item.id == itemId);
            setAcceptantCvDriverLicenses(updatedLicenses);
            axios.get(
                IP+"showAllNotYetDeterminedDriver",
                config
               ).then(res=>    {
                if(res.status){
                    setCVdriver(res.data.info_driver);
                }else{
                }
                   
                }).catch(function (error) {
                    });
        
          
        }else{
        }
           
           
        }).catch(function (error) {
            });
    };

 // Function to remove item from cart
 const removeFromCVriver = (itemId) => {
  axios.get(
    IP+"notAcceptDriver/"+itemId,
    config
   ).then(res=>    {
    if(res.status){
        const updatedLicenses = CVDriver.filter(item => item.id == itemId);
        setdeletedCvDriverLicenses(updatedLicenses);
        axios.get(
            IP+"showAllNotYetDeterminedDriver",
            config
           ).then(res=>    {
            if(res.status){
                setCVdriver(res.data.info_driver);
            }else{
            }
               
            }).catch(function (error) {
                });
    }else{
    }
       
       
    }).catch(function (error) {
        });

  const updatedLicenses = CVDriver.filter(item => item.id !== itemId);
  setCVdriver(updatedLicenses);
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
      <h1 className='titleM'>CV Driver</h1>
      <NavLink id="btaccept" className="btn btn-success opacity-125 btn-lg w-20  text-light" to="AcceptantCVLicenses">Acceptant Licenses</NavLink>
      <NavLink id="btdelete" className="btn btn-danger opacity-125 btn-lg w-20  text-light"to="DeletedCVLicenses" >Deleted Licenses</NavLink>
      {CVdriver.map((license, index) => (
      <Card id="carrd" className="my-4">License {index+1}
        <Card.Body id="cardbody">
            <div key={index}>
                 <img id="imagemedicine" src={`http://localhost:8000/storage/${(license.image).replace(/["]/g, '')}`}/>
                 <Button variant="success" onClick={()=>AcceptCV(license.id)}>Accept</Button>
                <Button variant="danger" onClick={() => removeFromCVriver(license.id)}>Delete</Button>
                <Button variant="primary" onClick={()=>handleDownloadImage(license.image)}>Download</Button>
            </div>
          
          </Card.Body>
          </Card>
          ))}
      </div>
      </div>
      </div>
    
     
  )
}
export default CVDriver