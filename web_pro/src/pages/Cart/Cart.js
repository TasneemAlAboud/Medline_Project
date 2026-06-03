import React, { useContext } from 'react'
import { useState, useEffect } from 'react';
import { AppContext } from '../../AppContext';
import { Button, Card } from 'react-bootstrap';
import { Link, NavLink } from 'react-router-dom';
import axios from 'axios';
import log from '../../components/Assets/mid.png';
import Sidebar from '../../components/sidebar/Sidebar';
import './Cart.css';
const Cart = () => {

  const { cart, setCart } = useContext(AppContext);
  const { sidebaropen, setsidebaropen } = useContext(AppContext);
  const { IP } = useContext(AppContext);
  const { setMessage } = useContext(AppContext);
  const [totalPrice, setTotalPrice] = useState(0);
  const tokeen = JSON.parse(localStorage.getItem("userData"));
  const config = {
        headers: {
            "Accept": "application/json",
            'Authorization': `Bearer ${tokeen}`,
        }
    }
    useEffect(() => {
     
      const cartwithconfirm = cart.map(item => {
        return { ...item, confirm: false };
    });
   setCart(cartwithconfirm);
     
},[]);
  // Function to remove item from cart
  const removeFromCart = (itemId) => {
    const updatedCart = cart.filter(item => item.id !== itemId);
    setCart(updatedCart);
  };

    useEffect(() => {
      let totalPrice = 0;
      cart.forEach(item => {
        totalPrice += item.price * item.quantity;
      });
      setTotalPrice(totalPrice);
    }, [cart]);

  return (
    <div>
      <div className="si">
       {sidebaropen && <Sidebar />}
       </div>
    <div className="navv">
    <nav className="navbar navbar-expand-md ">
            <div className="container-xxl ">

                <Link className="navbar-brand" to="/homepharmacy">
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

                <div id="link" className="collapse navbar-collapse justify-content-end align-center" >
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
      <div className='row justify-content-start mediciine-content'>
      <h1 className='titleC'>My Cart</h1>
      {cart.map((item,index)  => (
            <div key={item.id}>
           <Card id="carrd" className="my-4">medicine
              <Card.Body id="cardbody">
                 <img id="imagemedicine" src={`http://localhost:8000/storage/${(item.image).replace(/["]/g, '')}`}/>
              <Card.Title id="textcard">{item.name_medicine}</Card.Title>
              <Card.Text id="textcard">Quantity: {item.quantity}</Card.Text>
              <Card.Text id="textcard">Price: {item.price}.SP</Card.Text>
              <div className="mt-auto">
                {(item.confirm) && (<Button variant="success">Confirmed</Button>)}
              {(!item.confirm) &&(<div><Button
                    variant="danger"
                    size="sm"
                    onClick={() => removeFromCart(item.id)}
                  >
                    Remove
                  </Button>
                  <Button
                    variant="danger"
                    size="sm"
                   id="sendbill"
                    onClick={ e => {
                   
                      e.preventDefault();
                      axios.get(IP+"create_bill_pharma",
                      config
                     ).then(res => {
                      if(res.status===200){
                      localStorage.setItem("id_bill_pharma",JSON.stringify(res.data.id_bill))
                     
                      }
                      else{
                    }
                       
                       
                    }).catch(function (error) {
                        });
                     axios.post(
                      IP+"request_medicine",
                      {id_waMedicin:item.id,quantety:item.quantity,id_warehouse:localStorage.getItem("warehouse_id"),id_bill_pharma:localStorage.getItem("id_bill_pharma")},
                      config
                    ).then(response => {
                      if(response.status===200){
                      setMessage(response.data.message)
                      const updateCart=cart.map((item,idx)=>{
                        if(idx===index){
                          return {...item,confirm:true}
                        }
                        return item;
                      });
                    setCart(updateCart);
                     
                      }
                      else{
                    }
                       
                       
                    }).catch(function (error) {
                        });
                        axios.post(
                          IP+"notifications",
                          {message:`The pharmacy ${localStorage.getItem("pharmacyName")} was asked you drug from you`},
                          config
                        ).then(response => {
                          if(response.status===200){
                          }
                          else{
                        }
                           
                           
                        }).catch(function (error) {
                            });
                }}
                  >
                    Confirm
                  </Button></div>)}
          </div>
          </Card.Body>
          </Card>
         
            </div>
          ))}
          <p id='totalprice' style={{ textAlign: 'right' }}>Total Price: {totalPrice}.SP</p>

       {/* {Message && (
          <p id="msg">{Message}</p>
      )} */}
      </div>
      </div> 
      </div>
  )
}

export default Cart