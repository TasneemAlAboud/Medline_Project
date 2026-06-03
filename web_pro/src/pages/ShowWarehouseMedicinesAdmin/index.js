import React, { useContext, useState, useEffect } from 'react'
import { NavLink, Link } from 'react-router-dom';
import { Button } from 'react-bootstrap';
import { AppContext } from "../../AppContext";
import Sidebar from '../../components/sidebar/Sidebar'
import ProductCardAdmin from '../ProductCardAdmin'
import './index.css'
import log from '../../components/Assets/mid.png';
import image1 from '../../components/Assets/1.jfif';
import image2 from '../../components/Assets/2.jfif';
import image3 from '../../components/Assets/3.jfif';
import image4 from '../../components/Assets/4.jfif';
import image5 from '../../components/Assets/5.jfif';
import image6 from '../../components/Assets/6.jfif';
import image7 from '../../components/Assets/login7.jfif';
import image8 from '../../components/Assets/8.jfif';
import image9 from '../../components/Assets/8.jfif';
export const ShowWarehouseMedicinesAdmin = () => {
    const { sidebaropen, setsidebaropen } = useContext(AppContext);
    const { IP } = useContext(AppContext);
    const { cart, setCart } = useContext(AppContext);
   
    //   const quantity = getItemQuantity(id);
    const [products, setProducts] = useState([
        {id:1,medicinesname:'medicine Name',medicinedetails:'medicine details',medicineprice:'10',medicineimage:image1,medicinequantity:"quantity"},
        {id:2,medicinesname:'medicine Name',medicinedetails:'medicine details',medicineprice:'10',medicineimage:image2,medicinequantity:"quantity"},
        {id:3,medicinesname:'medicine Name',medicinedetails:'medicine details',medicineprice:'10',medicineimage:image3,medicinequantity:"quantity"},
        {id:4,medicinesname:'medicine Name',medicinedetails:'medicine details',medicineprice:'10',medicineimage:image4,medicinequantity:"quantity"},
        {id:5,medicinesname:'medicine Name',medicinedetails:'medicine details',medicineprice:'10',medicineimage:image5,medicinequantity:"quantity"},
        {id:6,medicinesname:'medicine Name',medicinedetails:'medicine details',medicineprice:'10',medicineimage:image6,medicinequantity:"quantity"},
        {id:7,medicinesname:'medicine Name',medicinedetails:'medicine details',medicineprice:'10',medicineimage:image7,medicinequantity:"quantity"},
        {id:8,medicinesname:'medicine Name',medicinedetails:'medicine details',medicineprice:'10',medicineimage:image8,medicinequantity:"quantity"},
        {id:9,medicinesname:'medicine Name',medicinedetails:'medicine details',medicineprice:'10',medicineimage:image9,medicinequantity:"quantity"},
    ]);

    // State for cart items
  
  // State for total price
  const [totalPrice, setTotalPrice] = useState(0);

  // Function to add item to cart
  const addToCart = (product) => {
    const existingItemIndex = cart.findIndex(item => item.id === product.id);
    if (existingItemIndex !== -1) {
      const updatedCart = [...cart];
      updatedCart[existingItemIndex].quantity++;
      setCart(updatedCart);
    } else {
      setCart([...cart, { ...product, quantity: 1 }]);
    }
  };

  // Function to remove item from cart
  const removeFromCart = (itemId) => {
   const updatedCart = cart.filter(item => item.id !== itemId);
   setCart(updatedCart);
  };

  // Function to increase quantity
  const increaseQuantity = (itemId) => {
    const updatedCart = [...cart];
    const itemIndex = updatedCart.findIndex(item => item.id === itemId);
    updatedCart[itemIndex].quantity++;
    setCart(updatedCart);
  };

  // Function to decrease quantity
  const decreaseQuantity = (itemId) => {
    const updatedCart = [...cart];
    const itemIndex = updatedCart.findIndex(item => item.id === itemId);
    if (updatedCart[itemIndex].quantity > 1) {
      updatedCart[itemIndex].quantity--;
      setCart(updatedCart);
    }
  };

  // Calculate total price
  useEffect(() => {
    let totalPrice = 0;
    cart.forEach(item => {
      totalPrice += item.medicineprice * item.quantity;
    });
    setTotalPrice(totalPrice);
  }, [cart]);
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
                         )} */}
                         
                         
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
  <div className="row justify-content-start medicine-content">
    <div className="col-md-9" style={{width:'90%'}}>
      <h2>Products</h2>
      <div className="row">
        {products.map(product => (
          <div key={product.id} className="col-md-4">
            <ProductCardAdmin product={product} addToCart={addToCart} />
          </div>
        ))}
      </div>
    </div>
   
  </div>
</div>
 );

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