import React, { useContext, useEffect } from 'react'
import Navbar from '../../components/Navbar'
import { NavLink, Link } from 'react-router-dom'
import { Button } from 'react-bootstrap'
import { AppContext } from '../../AppContext'
import axios from 'axios'
import Sidebar from '../../components/sidebar/Sidebar'
import { Card } from 'react-bootstrap'
import './index.css'
import log from '../../components/Assets/mid.png'
import img1 from '../../components/Assets/license.jfif'

export const AcceptantPharmaciesLicenses = () => {
  const { sidebaropen, setsidebaropen } = useContext(AppContext)
  const { AcceptantPharmaciesLicenses, setAcceptantPharmaciesLicenses } =
    useContext(AppContext)
  const { IP, setIP } = useContext(AppContext)
  const tokeen = JSON.parse(localStorage.getItem('userData'))
  const config = {
    headers: {
      Accept: 'application/json',
      Authorization: `Bearer ${tokeen}`
    }
  }
  useEffect(() => {
    axios
      .get(IP + 'showAllAcceptPharma', config)
      .then(res => {
        if (res.status) {
          setAcceptantPharmaciesLicenses(res.data.info_pharma)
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
            >
              <ul className='navbar-nav'>
                <li className='nav-item'>
                  <NavLink
                    className='nav-link text-light mx-2  rounded-pill fw-light'
                    to='/profileAdmin'
                  >
                    <i id='proic' class='bi bi-person-fill'></i>
                  </NavLink>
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
          <h1 className='titleM'>Acceptant Pharmacies Licenses</h1>
          {AcceptantPharmaciesLicenses.map((license, index) => (
            <Card id='carrd' className='my-4'>
              License {index + 1}
              <Card.Body id='cardbody'>
                <div key={index}>
                  <img
                    id='imagemedicine'
                    src={
                      license.license
                        ? `http://localhost:8000/storage/${license.license.replace(
                            /[""]/g,
                            ''
                          )}`
                        : img1
                    }
                    alt='license'
                  />
                  <Button variant='success'>Acceptant</Button>
                </div>
              </Card.Body>
            </Card>
          ))}
        </div>
      </div>
    </div>
  )
}
export default AcceptantPharmaciesLicenses
