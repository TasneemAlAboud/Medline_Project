import React, { useContext, useEffect,useState } from 'react';
import axios from 'axios';
import { NavLink,Link } from 'react-router-dom';
import { AppContext } from "../../AppContext";
import Footer from '../../components/Footer/index'
import './index.css'
import Sidebar from '../../components/sidebar/Sidebar'
import ShowWarehouses from '../ShowWarehouses';
import log from '../../components/Assets/mid.png';
import { Button} from 'react-bootstrap'
import Modal from 'react-modal';
import API_BASE from '../../api';
Modal.setAppElement('#root'); // لتجنب مشاكل الوصول

const HomePharmacy = () => {
    const [isOpen, setIsOpen] = useState(false);
    const [notifications, setNotifications] = useState([]);
    const [notificationsCount, setNotificationsCount] = useState([]);

    useEffect(() => {
        fetchNotifications();
    }, []);

    const fetchNotifications = async () => {
        const response = await axios.get(`${API_BASE}notifications`);
        setNotifications(response.data.unread_notifications);
        setNotificationsCount(response.data.uncount);
    };

    const markAsRead = async (id) => {
        await axios.post(`${API_BASE}notifications/${id}/read`);
        fetchNotifications();
    };
    const {sidebaropen ,setsidebaropen}=useContext(AppContext);
    const role=localStorage.getItem("role");
    const toggleModal = () => {
        setIsOpen(!isOpen);
    };

 if(role==3){
    return (
        <div>
        <div className='homepharmacy'>
        <nav className="navbar navbar-expand-md ">
                <div className="container-xxl ">
    
                    <Link className="navbar-brand " >
                        <button onClick={()=>{setsidebaropen(true)}} className="listbtn">
                    <i class="bi bi-list list"></i>
                    </button>
                    <img id="imglogo"src={log}alt="Logo Image" /> 
                        <span id="GoPharme3" className=" fw-bold">
                            GoPharme
                        </span>
                    </Link>
                    <button className="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#main-nav" aria-controls="main-nav" aria-expanded="false" aria-label="Toggle navigation">
                        <span className="navbar-toggler-icon"></span>
                    </button>
    
                    <div id="link" className="collapse navbar-collapse justify-content-end align-center" id="main-nav">
                        <ul className="navbar-nav">
                        
                        {/* <li className="nav-item">
                            <NavLink className="nav-link text-light mx-2  rounded-pill fw-light" to='/'>About Us</NavLink>
                            </li>
                            <li className='nav-item'>
                                <NavLink className='nav-link text-light mx-2  rounded-pill fw-light' to='/login'>Team</NavLink>
                            </li> */}
                            <li className='nav-item'>
                                <NavLink className='nav-link text-light mx-2  rounded-pill fw-light' to='/profile'><i id="proic" class="bi bi-person-fill"></i></NavLink>
                            </li>
                            <li className="nav-item">
                                <div className="notification-icon">
                            <NavLink className="nav-link text-light mx-2  rounded-pill fw-light" ><i class="bi bi-bell"></i></NavLink>
                         
                            
                            </div>
                            </li>
                            <li className='nav-item'>
                                <NavLink className='nav-link text-light mx-2  rounded-pill fw-light' to='/home'><i className="bi bi-box-arrow-right"></i></NavLink>
                            </li>
                        </ul>
                    </div>
                </div>
            </nav>
         {sidebaropen && <Sidebar />}
         
           <div className="container">
          <div className='home-content'>
          <h1 className='title2'>This Site Offers you Great Services.In The Bottom There are Many Medical Warehouses That Can Ask Their Drugs You Want.</h1>
            {/* <button className='btn2  opacity-hover  mb-2'>Learn more </button> */}
          </div>
         
          </div>
          </div>
          <section className="showwarehouses">
            <ShowWarehouses/>
            <Footer/>
          </section>
          </div>
      )
 }
    
    //The Role Is Admin
        else if(role==2) {return (
    <div>
     <div className='homepharmacy'>
       <nav className="navbar navbar-expand-md ">
            <div className="container-xxl ">

                <Link className="navbar-brand " >
                    <button onClick={()=>{setsidebaropen(true)}} className="listbtn">
                <i class="bi bi-list list"></i>
                </button>
                <img id="imglogo"src={log}alt="Logo Image" /> 
                    <span id="GoPharme3" className=" fw-bold">
                        GoPharme
                    </span>
                </Link>
                <button className="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#main-nav" aria-controls="main-nav" aria-expanded="false" aria-label="Toggle navigation">
                    <span className="navbar-toggler-icon"></span>
                </button>

                <div id="link" className="collapse navbar-collapse justify-content-end align-center">
                    <ul className="navbar-nav">
                    
                    {/* <li className="nav-item">
                        <NavLink className="nav-link text-light mx-2  rounded-pill fw-light" to='/'>About Us</NavLink>
                        </li>
                        <li className='nav-item'>
                            <NavLink className='nav-link text-light mx-2  rounded-pill fw-light' to='/login'>Team</NavLink>
                        </li> */}
                        <li className='nav-item'>
                            <NavLink className='nav-link text-light mx-2  rounded-pill fw-light' to='/profile'><i id="proic" class="bi bi-person-fill"></i></NavLink>
                        </li>
                        <li className="nav-item">
                            <div className="notification-icon">
                        <NavLink className="nav-link text-light mx-2  rounded-pill fw-light"  ><button  onClick={toggleModal} id="not"><i class="bi bi-bell"></i></button></NavLink>
                        {notificationsCount >0 && (<span className="count">{notificationsCount}</span>)}
                        </div>
                        </li>
                        <li className='nav-item'>
                                <NavLink className='nav-link text-light mx-2  rounded-pill fw-light' to='/home'><i className="bi bi-box-arrow-right"></i></NavLink>
                            </li>
                    </ul>
                </div>
            </div>
        </nav>
     {sidebaropen && <Sidebar />}
     
       <div className="container">
           <div className="Model">
       <Modal id= "Model"isOpen={isOpen} onRequestClose={toggleModal} contentLabel="الإشعارات">
                <button id="closenot" onClick={toggleModal}><i className="bi bi-x-circle-fill "></i></button>
                <h2>الإشعارات</h2>
                <ul>
                    {notifications.map(notification => (
                        <li key={notification.id} style={{ textDecoration: notification.is_read ? 'line-through' : 'none' }}>
                            {notification.message}
                            {!notification.is_read && (
                                <Button id="read" variant='primary' onClick={() => markAsRead(notification.id)}>read</Button>
                            )}
                        </li>
                    ))}
                </ul>
            </Modal>
            </div>
            </div>
      </div>
      </div>
    
     
        )
    }
    else return (
        <div>
        <div className='homepharmacy'>
        <nav className="navbar navbar-expand-md ">
                <div className="container-xxl ">
    
                    <Link className="navbar-brand " >
                        <button onClick={()=>{setsidebaropen(true)}} className="listbtn">
                    <i class="bi bi-list list"></i>
                    </button>
                    <img id="imglogo"src={log}alt="Logo Image" /> 
                        <span id="GoPharme3" className=" fw-bold">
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
                            <li className='nav-item'>
                                <NavLink className='nav-link text-light mx-2  rounded-pill fw-light' to='/home'><i className="bi bi-box-arrow-right"></i></NavLink>
                            </li>
                        </ul>
                    </div>
                </div>
            </nav>
         {sidebaropen && <Sidebar />}
         
           <div className="container">
          <div className='home-content'>
          </div>
          </div>
          </div>
          </div>
    )  
  
}

export default HomePharmacy