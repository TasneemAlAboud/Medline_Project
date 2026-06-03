import React, { Component } from 'react'
import axios from 'axios'
import { NavLink } from 'react-router-dom'
import './index.css'
import image1 from '../../components/Assets/11.jpg'
import logoware from '../../components/Assets/warehouse.webp'
import API_BASE from '../../api';

class AdminWarehouses extends Component {
  constructor (props) {
    super(props)
    this.state = {
      Warehouses: []
    }
  }

  tokeen = JSON.parse(localStorage.getItem('userData'))
  config = {
    headers: {
      Accept: 'application/json',
      Authorization: `Bearer ${this.tokeen}`
    }
  }

  componentDidMount () {
    axios
      .get(`${API_BASE}showAllAcceptWarehouse2`, this.config)
      .then(res => {
        if (res.status) {
          this.setState({
            Warehouses: res.data.info_warehouse
          })
        } else {
        }
      })
      .catch(function (error) {
      })
  }

  render () {
    return (
      <section>
        <div className='container-xxl'>
          <span id='span'>
            <p id='textWarehouse' className='text-center container display-6'>
              <img id='logophar' src={logoware} /> Warehouses
            </p>
          </span>
          <div className='row'>
            {this.state.Warehouses.map(warehouse => (
              <div key={warehouse.id} className='col-lg-4 p-4'>
                <div className=' p-4'>
                  <div className='card shadow-lg '>
                    <div>
                      <img
                        src={
                          warehouse.image
                            ? `http://localhost:8000/storage/${warehouse.image}`
                            : '/fallback.png'
                        }
                        alt='warehouse'
                      />
                      <div className='card-body'>
                        <h5 id='Waname' className='card-title'>
                          {warehouse.WaName}
                        </h5>
                        <div className='d-flex flex-row' id='divphone'>
                          <i className='bi bi-telephone-fill text-dark '></i>{' '}
                          <p id='Waphone' className='card-text'>
                            {warehouse.WaPhone}
                          </p>
                        </div>

                        <NavLink
                          to={{
                            pathname: '/showwarehousemedicines',
                            warehouse_id: warehouse.id
                          }}
                        >
                          {' '}
                          <button className='btn btn-danger opacity-75  mb-2'>
                            show medicines{' '}
                          </button>
                        </NavLink>
                      </div>
                    </div>
                  </div>
                </div>
              </div>
            ))}
          </div>
        </div>
      </section>
    )
  }
}

export default AdminWarehouses
