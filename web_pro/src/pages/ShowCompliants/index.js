import React, { useContext, useState, useEffect } from 'react'
import { NavLink, Link } from 'react-router-dom'
import { Button} from 'react-bootstrap'
import { AppContext } from '../../AppContext'
import axios from 'axios'
import Sidebar from '../../components/sidebar/Sidebar'
import { Card } from 'react-bootstrap'
import './index.css'
import log from '../../components/Assets/mid.png'
import img1 from '../../components/Assets/license.jfif'
import img2 from '../../components/Assets/license.jfif'
import img3 from '../../components/Assets/license.jfif'

export const ShowComplaints = () => {
  const { sidebaropen, setsidebaropen } = useContext(AppContext)
  const { IP, setIP } = useContext(AppContext)
  
  const [PharmaciesLicenses, setPharmaciesLicenses] = useState([
    { id: 1, Certificate: img1 },
    { id: 2, Certificate: img2 },
    { id: 3, Certificate: img3 }
  ])
  const [Complaints , setComplaints]=useState([]);


  const tokeen = JSON.parse(localStorage.getItem('userData'))
  const config = {
    headers: {
      Accept: 'application/json',
      Authorization: `Bearer ${tokeen}`
    }
  }
  useEffect(() => {
    axios
      .get(IP+'show_complaintsPh', config)
      .then(res => {
        if (res.status) {
          setComplaints(res.data)
          //    
        } else {
        }
      })
      .catch(function (error) {
      })
  }, [])
 
  return (
    <div className='medicine'>
      <div className='si'>{sidebaropen && <Sidebar />}</div>
      <div className='navv'>
        <nav className='navbar navbar-expand-md '>
          <div className='container-xxl '>
            <Link className='navbar-brand '>
              <button
                onClick={() => {
                  setsidebaropen(true)
                }}
                className='listbtn'
              >
                <i class='bi bi-list list'></i>
              </button>
              <img id='imglogo' src={log} alt='Logo Image' />
              <span id='GoPharme' className=' fw-bold'>
                GoPharme
              </span>
            </Link>
            <button
              className='navbar-toggler'
              type='button'
              data-bs-toggle='collapse'
              data-bs-target='#main-nav'
              aria-controls='main-nav'
              aria-expanded='false'
              aria-label='Toggle navigation'
            >
              <span className='navbar-toggler-icon'></span>
            </button>

            <div
              id='link'
              className='collapse navbar-collapse justify-content-end align-center'
              id='main-nav'
            >
              <ul className='navbar-nav'>
               
              <li className='nav-item'>
                                <NavLink className='nav-link text-light mx-2  rounded-pill fw-light' to='/profileAdmin'><i id="proic" class="bi bi-person-fill"></i></NavLink>
                            </li>
                <li className='nav-item'>
                  <NavLink
                    className='nav-link text-light mx-2  rounded-pill fw-light'
                    to='/'
                  >
                    <i class='bi bi-bell'></i>
                  </NavLink>
                </li>
              </ul>
            </div>
          </div>
        </nav>
      </div>

      <div className='container'>
        <div className='row justify-content-center '>
          <h1 className='complaints'>Complaints </h1>
          <div>
        <button onClick={()=>{  axios
      .get(IP+'show_complaintsPh', config)
      .then(res => {
        if (res.status) {
          setComplaints(res.data)
          //    
        } else {
        }
      })
      .catch(function (error) {
      })
  }} className='btn2 opacity-hover' style={{marginRight:"1px",backgroundColor:"blue",border:"transparent",width:'24%'}} >Pharmacy Complaints </button>
         <button onClick={()=>{  axios
      .get(IP+'show_complaintsWa', config)
      .then(res => {
        if (res.status) {
          setComplaints(res.data)
          //    
        } else {
        }
      })
      .catch(function (error) {
      })
  }} className='btn2 opacity-hover' style={{marginRight:"1px",backgroundColor:"tomato",border:"transparent",width:'24%'}}>Warehouse Complaints </button>
        <button onClick={()=>{  axios
      .get(IP+'showallcomplaint_user', config)
      .then(res => {
        if (res.status) {
          setComplaints(res.data.all_complaint_user)
          //    
        } else {
        }
      })
      .catch(function (error) {
      })
  }} className='btn2 opacity-hover' style={{marginRight:"1px",backgroundColor:"green",border:"transparent",width:'24%'}}>User Complaints </button>
         <button onClick={()=>{  axios
      .get(IP+'showallcomplaint_driver', config)
      .then(res => {
        if (res.status) {
          setComplaints(res.data.all_complaint_driver)
          //    
        } else {
        }
      })
      .catch(function (error) {
      })
  }} className='btn2 opacity-hover' style={{marginRight:"1px",backgroundColor:"rgb(25, 202, 233)",border:"transparent",width:'24%'}}>Driver Complaints </button>
          </div>
          <table className="table table-striped">
            <thead>    
              <tr>
                <th>id</th>
                <th>Category User</th>
                <th>His Email</th>
                <th>His Phone</th>
                <th>Description</th>
              </tr>
              
            </thead>
            <tbody>
              {Complaints.map((complain,index) => (
                  <tr key={complain.id}>
                    <td>{complain.id}</td>
                    <td>{complain.category_user}</td>
                    <td>{complain.his_email}</td>
                    <td>{complain.his_phone}</td>
                    <td>{complain.description}</td>
                  </tr>
                ))
                }
            </tbody>
          </table>
        </div>
      </div>

    </div>
  )
}
export default ShowComplaints
