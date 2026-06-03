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

export const PharmaciesLicenses = () => {
  const { sidebaropen, setsidebaropen } = useContext(AppContext)
  const { IP, setIP } = useContext(AppContext)
  const s ="public/uploads/license.png";
  const [urlimg ,seturlimg]=useState("public/uploads/license.png");
  
  const [PharmaciesLicenses, setPharmaciesLicenses] = useState([
    { id: 1, Certificate: img1 },
    { id: 2, Certificate: img2 },
    { id: 3, Certificate: img3 }
  ])
  const {
    AcceptantPharmaciesLicenses,
    setAcceptantPharmaciesLicenses
  } = useContext(AppContext)
  const {
    deletedPharmaciesLicenses,
    setdeletedPharmaciesLicenses
  } = useContext(AppContext)

  const tokeen = JSON.parse(localStorage.getItem('userData'))
  const config = {
    headers: {
      Accept: 'application/json',
      Authorization: `Bearer ${tokeen}`
    }
  }
  useEffect(() => {
    axios
      .get(IP+'showAllNotYetDeterminedPharma', config)
      .then(res => {
        if (res.status) {
          setPharmaciesLicenses(res.data.info_pharma)
          //    
        } else {
        }
      })
      .catch(function (error) {
      })
  }, [])
  const Acceptlicense = (itemId, e) => {
    axios
      .get(IP+'AcceptPharma/' + itemId, config)
      .then(res => {
        if (res.status) {
          const updatedLicenses = PharmaciesLicenses.filter(
            item => item.id == itemId
          )
          setAcceptantPharmaciesLicenses(updatedLicenses)
          axios
          .get(IP+'showAllNotYetDeterminedPharma', config)
          .then(res => {
            if (res.status) {
              setPharmaciesLicenses(res.data.info_pharma)
              //    
            } else {
            }
          })
          .catch(function (error) {
          })

          //    
        } else {
        }
      })
      .catch(function (error) {
      })
  }
  // Function to remove item from cart
  const removeFromPharmaciesLicenses = itemId => {
    axios
      .get(IP+'notAcceptPharma/' + itemId, config)
      .then(res => {
        if (res.status) {
          const updatedLicenses = PharmaciesLicenses.filter(
            item => item.id == itemId
          )
          setdeletedPharmaciesLicenses(updatedLicenses)
          axios
          .get(IP+'showAllNotYetDeterminedPharma', config)
          .then(res => {
            if (res.status) {
              setPharmaciesLicenses(res.data.info_pharma)
              //    
            } else {
            }
          })
          .catch(function (error) {
          })
          //    
        } else {
        }
      })
      .catch(function (error) {
      })

    const updatedLicenses = PharmaciesLicenses.filter(
      item => item.id !== itemId
    )
    setPharmaciesLicenses(updatedLicenses)
  }

  const handleDownloadImage = certificate => {
    // Create a link element
    const link = document.createElement('a')
    link.href = certificate
    link.download = certificate // Set the file name
    document.body.appendChild(link)
    link.click()
    document.body.removeChild(link)
  }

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
        <div className='row justify-content-start mediciine-content'>
          <h1 className='titleM'>Pharmacies Licenses</h1>
          <NavLink
            id='btaccept'
            className='btn btn-success opacity-125 btn-lg w-20  text-light'
            to='AcceptantPhLicenses'
          >
            Acceptant Licenses
          </NavLink>
          <NavLink
            id='btdelete'
            className='btn btn-danger opacity-125 btn-lg w-20  text-light'
            to='DeletedPhLicenses'
          >
            Deleted Licenses
          </NavLink>
          {PharmaciesLicenses.map((license, index) => (
            <Card id='carrd' className='my-4'>
              License {index + 1}
              <Card.Body id='cardbody'>
                <div key={index}>
                  <img id='imagemedicine' src={img1} />
                  <Card.Title id=""  style={{marginRight:"250px",paddingTop:"40px"}}>Pharmacy Name: {license.PhName}</Card.Title>
                  <Card.Text id="" style={{marginRight:"260px"}}>Pharmacy email: {license.email}</Card.Text>
                  <Button style={{marginLeft:"420px",marginRight:"5px"}}
                    variant='success'
                    onClick={() => Acceptlicense(license.id)}
                  >
                    Accept
                  </Button>
                  <Button style={{ marginRight:"5px"}}
                    variant='danger'
                    onClick={() => removeFromPharmaciesLicenses(license.id)}
                  >
                    Delete
                  </Button>
                  <Button 
                    variant='primary'
                    onClick={() => handleDownloadImage(license.Certificate)}
                  >
                    Download
                  </Button>
                </div>
              </Card.Body>
            </Card>
          ))}
        </div>
      </div>

     
    </div>
  )
}
export default PharmaciesLicenses
