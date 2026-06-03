import API_BASE from '../../api';
import React, { useContext,useState ,useEffect} from 'react';
import axios from 'axios';
import { NavLink,Link } from 'react-router-dom';
import Modal from 'react-modal';
import { AppContext } from "../../AppContext";
import log from '../../components/Assets/mid.png';
import Sidebar from '../../components/sidebar/Sidebar'

Modal.setAppElement('#root'); // لتجنب مشاكل الوصول

const Notifications = () => {
    const [isOpen, setIsOpen] = useState(false);
    const [notifications, setNotifications] = useState([]);
    const [notificationsCount, setNotificationsCount] = useState([]);
    const {sidebaropen ,setsidebaropen}=useContext(AppContext);
    const role=localStorage.getItem("role");
    useEffect(() => {
        fetchNotifications();
    }, []);

    const fetchNotifications = async () => {
        const response = await axios.get(`${API_BASE}notifications`);
        setNotifications(response.data.notifications);
        setNotificationsCount(response.data.uncount);
    };

    const markAsRead = async (id) => {
        await axios.post(`${API_BASE}notifications/${id}/read`);
        fetchNotifications();
    };
   
    
    const toggleModal = () => {
        setIsOpen(!isOpen);
    };

   

    return (
        <div>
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
                        <NavLink className="nav-link text-light mx-2  rounded-pill fw-light" id="iconnot" ><button onClick={toggleModal}><i class="bi bi-bell"></i></button></NavLink>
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
            
            <Modal isOpen={isOpen} onRequestClose={toggleModal} contentLabel="الإشعارات">
                <h2>الإشعارات</h2>
                <button onClick={toggleModal}>إغلاق</button>
                <ul>
                    {notifications.map(notification => (
                        <li key={notification.id} style={{ textDecoration: notification.is_read ? 'line-through' : 'none' }}>
                            {notification.message}
                            {!notification.is_read && (
                                <button onClick={() => markAsRead(notification.id)}>read</button>
                            )}
                        </li>
                    ))}
                </ul>
            </Modal>
        </div>
    );
};

export default Notifications;
