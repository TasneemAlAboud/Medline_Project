import React, { useContext, useState } from 'react'
import { NavLink, Link } from 'react-router-dom';
import { Button, Card } from 'react-bootstrap';
import { AppContext } from "../../AppContext";
import Sidebar from '../../components/sidebar/Sidebar'
import './index.css'
import log from '../../components/Assets/mid.png';
import img1 from '../../components/Assets/license.jfif'
import img2 from '../../components/Assets/license.jfif'
import img3 from '../../components/Assets/license.jfif'
export const UserOrders = () => {
    const { sidebaropen, setsidebaropen } = useContext(AppContext);
   
    //   const quantity = getItemQuantity(id);
    const [PharmaciesLicenses, setPharmaciesLicenses] = useState([
        {id:1,Certificate:img1},
        {id:2,Certificate:img2},
        {id:3,Certificate:img3},
       
 ],


    );
 

 // Function to remove item from cart
 const removeFromPharmaciesLicenses = (itemId) => {
  const updatedLicenses = PharmaciesLicenses.filter(item => item.id !== itemId);
  setPharmaciesLicenses(updatedLicenses);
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
                                <NavLink className='nav-link text-light mx-2  rounded-pill fw-light' to='/profile'><i id="proic" class="bi bi-person-fill"></i></NavLink>
                            </li>
                        <li className="nav-item">
                        <NavLink className="nav-link text-light mx-2  rounded-pill fw-light" to='/'><i class="bi bi-bell"></i></NavLink>
                        </li>
                        {/* <li className='nav-item'>
                            <NavLink className='nav-link text-light mx-2  rounded-pill fw-light' to='/profile'> <img id="prof"width="30px" src={avatar} alt="avatar"/></NavLink>
                        </li> */}
                        {/* { (
        <NavLink
         to="/cart"><Button
            style={{ width: "3rem", height: "3rem", position: "relative" }}
            variant="outline-light"
            className="rounded-circle"
            
          >
            <svg
              xmlns="http://www.w3.org/2000/svg"
              viewBox="0 0 576 512"
              fill="currentColor"
            >
              <path d="M96 0C107.5 0 117.4 8.19 119.6 19.51L121.1 32H541.8C562.1 32 578.3 52.25 572.6 72.66L518.6 264.7C514.7 278.5 502.1 288 487.8 288H170.7L179.9 336H488C501.3 336 512 346.7 512 360C512 373.3 501.3 384 488 384H159.1C148.5 384 138.6 375.8 136.4 364.5L76.14 48H24C10.75 48 0 37.25 0 24C0 10.75 10.75 0 24 0H96zM128 464C128 437.5 149.5 416 176 416C202.5 416 224 437.5 224 464C224 490.5 202.5 512 176 512C149.5 512 128 490.5 128 464zM512 464C512 490.5 490.5 512 464 512C437.5 512 416 490.5 416 464C416 437.5 437.5 416 464 416C490.5 416 512 437.5 512 464z" />
            </svg>
            <div
              className="rounded-circle bg-danger d-flex justify-content-center align-item-center"
              style={{
                color: "white",
                width: "1.5rem",
                height: "1.5rem",
                position: "absolute",
                bottom: 0,
                right: 0,
                transform: "translate(25%, 25%)",
              }}
            >
            
            </div>
          </Button>
          </NavLink>
        )}
                         */}
                        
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
        </div>
       
   
        <div className="container">
      <div className='row justify-content-start medicine-content'>
      <h1 className='title'>Users Orders</h1>
      {PharmaciesLicenses.map((license, index) => (
      <Card id="card" className="my-4">Order {index+1}
        <Card.Body id="cardbody">
            <div key={index}>
                 <img id="imagemedicine" src={license.Certificate}/>
                 <Button variant="success"style={{"margin-top":"80px","margin-right":"10px"}} >Accept</Button>
                <Button variant="danger" style={{"margin-top":"80px"}} onClick={() => removeFromPharmaciesLicenses(license.id)}>Delete</Button>
            </div>
          
          </Card.Body>
          </Card>
          ))}

     
      </div>
      </div>
       
     
  
  

       {/* <div className="container">
      <div className='row justify-content-start medicine-content'>
      <h1 className='title'>My Medicines</h1>
      {products.map((item, index) => (
            <div key={item.id}>
           <Card id="card" className="my-4">medicine
        <Card.Body id="cardbody">
           
                 <img id="imagemedicine" src={item.medicineimage}/>
              <Card.Title id="textcard">{item.medicinesname}</Card.Title>
              <Card.Text id="textcard"> {item.medicinedetails}</Card.Text>
              <Card.Text id="textcard"> {item.medicinequantity}</Card.Text>
              <Card.Text id="textcard"> {FormatCurrency(item.medicineprice)}</Card.Text>
              <div className="mt-auto">
          { getItemQuantity(item.id) ===0 ? (
            <Button className="w-100" onClick={()=>addToCart(item)}>
              Add To Cart
            </Button>
          ) : (
           
            <div
              className="d-flex align-items-center flex-column"
              style={{ gap: "0.5rem" }}
            >
                
                {(
                    <div>
                      <div
                      className="d-flex align-items-center justify-content-center"
                      style={{ gap: "0.5rem" }}
                    >
                      <Button onClick={() => decreaseCartQuantity(item.id)}>-</Button>
                      <div>
                        <span className="fs-3">{ getItemQuantity(item.id)} in cart</span>
                      </div>
                      <Button onClick={() => increaseCartQuantity(item.id)}>+</Button>
                    </div>
                      <div>
          
                      <Button
                        variant="danger"
                        size="sm"
                        onClick={() => removeFromCart(item.id)}
                      >
                        Remove
                      </Button>
                    </div>
                    </div>
                )}
          
            </div>
          )}
        </div>
          
          </Card.Body>
          </Card>
            </div>
          ))}

     </div>
      
      </div> */}
       
      </div>
    
     
  )
}
export default UserOrders