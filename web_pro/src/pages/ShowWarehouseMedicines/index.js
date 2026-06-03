import React, { useContext, useState, useEffect } from 'react'
import { NavLink, Link } from 'react-router-dom';
import axios from 'axios';
import { Button } from 'react-bootstrap';
import { AppContext } from "../../AppContext";
import Sidebar from '../../components/sidebar/Sidebar'
import ProductCard from '../ProductCard';
import ProductCardAdmin from '../ProductCardAdmin';
import './index.css'
import log from '../../components/Assets/mid.png';
export const ShowWarehouseMedicines = (props) => {
    const { sidebaropen, setsidebaropen } = useContext(AppContext);
    const { IP } = useContext(AppContext);
    const { cart, setCart } = useContext(AppContext);
    const { products, setProducts } = useContext(AppContext);
    const { name, setname } = useContext(AppContext);
   
    //   const quantity = getItemQuantity(id);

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
const tokeen = JSON.parse(localStorage.getItem("userData"))
   const config = {
        headers: {
            "Accept": "application/json",
            'Authorization': `Bearer ${tokeen}`,
        }
    }
useEffect(() => {
  localStorage.setItem("warehouse_id",JSON.stringify(props.history.location.warehouse_id))
  // الشيفرة التي تريد تنفيذها عند تحميل المكون
  axios.get(
      IP+"showmedicinewabyid/"+props.history.location.warehouse_id,
      config
     ).then(res=>    {
      if(res.status){
          setProducts(res.data);
      //    
      }else{
      }
         
         
      }).catch(function (error) {
          });
     
},[]);
// Calculate total price
useEffect(() => {
  let totalPrice = 0;
  cart.forEach(item => {
    totalPrice += item.medicineprice * item.quantity;
  });
  setTotalPrice(totalPrice);
}, [cart]);
const role=localStorage.getItem("role")
if(role==3){
  return (

    <div className='medicine'>
       <div className="si">
       {sidebaropen && <Sidebar />}
       </div>
    <div className="navv">
    <nav className="navbar navbar-expand-md ">
            <div className="container-xxl ">

                <Link className="navbar-brand " to="/">
                    <button onClick={()=>{setsidebaropen(true)}} className="listbtn">
                <i className="bi bi-list list"></i>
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
                            <NavLink className='nav-link text-light mx-2  rounded-pill fw-light' to='/profile'><i id="proic" className="bi bi-person-fill"></i></NavLink>
                        </li>
                        <li className="nav-item">
                        <NavLink className="nav-link text-light mx-2  rounded-pill fw-light" to='/'><i className="bi bi-bell"></i></NavLink>
                        </li>
                        {/* <li className='nav-item'>
                            <NavLink className='nav-link text-light mx-2  rounded-pill fw-light' to='/profile'> <img id="prof"width="30px" src={avatar} alt="avatar"/></NavLink>
                        </li> */}
                        { (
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
              onClick={e=>{
                axios.get(
                  IP+"create_bill_pharma",
                  config
                 ).then(res=>    {
                  if(res.status){
                  //    
                  }else{
                  }
                     
                     
                  }).catch(function (error) {
                      });
              }}
            >
              <path d="M96 0C107.5 0 117.4 8.19 119.6 19.51L121.1 32H541.8C562.1 32 578.3 52.25 572.6 72.66L518.6 264.7C514.7 278.5 502.1 288 487.8 288H170.7L179.9 336H488C501.3 336 512 346.7 512 360C512 373.3 501.3 384 488 384H159.1C148.5 384 138.6 375.8 136.4 364.5L76.14 48H24C10.75 48 0 37.25 0 24C0 10.75 10.75 0 24 0H96zM128 464C128 437.5 149.5 416 176 416C202.5 416 224 437.5 224 464C224 490.5 202.5 512 176 512C149.5 512 128 490.5 128 464zM512 464C512 490.5 490.5 512 464 512C437.5 512 416 490.5 416 464C416 437.5 437.5 416 464 416C490.5 416 512 437.5 512 464z" />
            </svg>
           
          </Button>
          </NavLink>
        )}
                        
                        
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
          <h2 className='ongoo'>Warehouse Medicines</h2>
          <div className="Searchhdiv"><form onSubmit={(e)=>{e.preventDefault();
                  if(name===""){
                    axios.get(
                      IP+"showmedicinewabyid/"+props.history.location.warehouse_id,
                      config
                     ).then(res=>    {
                      if(res.status){
                          setProducts(res.data);
                      //    
                      }else{
                      }
                         
                         
                      }).catch(function (error) {
                          });
                  }
                  else{
                    axios.post(
                      IP+"searchwamedicin",
                      {name:name,id_warehouse:props.history.location.warehouse_id},
                      config
                    )
                    
                    .then(response => {
                      // access response.data in order to check formcarry response
                      if(response.status===200){
                      setProducts(response.data);
                    
                        // handle success
                      } else {
                        // handle error
                        this.setState({
                          error:response.data.message
                        })
                      }
               
                    })
                    .catch(function (error) {
                    });
                  
                   
                
                 
                
                  
          }}}> <input onChange={(e)=>setname(e.target.value)} name="name"id="name" className="Searchh" type="text" placeholder="Search......."/><span><i id="icSearchh" className="bi bi-search"></i></span></form></div>

          <div className="row">
            {products.map(product => (
              <div key={product.id} className="col-md-4">
                <ProductCard product={product} addToCart={addToCart} />
              </div>
            ))}
          </div>
        </div>
       
      </div>
    </div>
    </div>
  )
}
 
  

else return (
         <div className='medicine'>
        <div className="si">
        {sidebaropen && <Sidebar />}
        </div>
     <div className="navv">
     <nav className="navbar navbar-expand-md ">
             <div className="container-xxl ">

                 <Link className="navbar-brand " to="/">
                     <button onClick={()=>{setsidebaropen(true)}} className="listbtn">
                 <i className="bi bi-list list"></i>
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
                                <NavLink className='nav-link text-light mx-2  rounded-pill fw-light' to='/profile'><i id="proic" className="bi bi-person-fill"></i></NavLink>
                            </li>
                        <li className="nav-item">
                        <NavLink className="nav-link text-light mx-2  rounded-pill fw-light" to='/'><i className="bi bi-bell"></i></NavLink>
                        </li>
                        {/* <li className='nav-item'>
                            <NavLink className='nav-link text-light mx-2  rounded-pill fw-light' to='/profile'> <img id="prof"width="30px" src={avatar} alt="avatar"/></NavLink>
                        </li> */}
                          
                        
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
    </div>
       )
       
    
     
  
}
