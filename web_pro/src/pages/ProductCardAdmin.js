import React from 'react'
import { Button, Container, Nav, Navbar as NavbarBs } from 'react-bootstrap'
import FormatCurrency from './FormatCurrency'
import { useContext } from 'react'
import { AppContext } from '../AppContext'
import image2 from '../components/Assets/2a.jfif'
function ProductCardAdmin({ product, addToCart }) {
  const {
    getItemQuantity,
    increaseQuantity,
    decreaseQuantity,
    removeFromCart
  } = useContext(AppContext)
  return (
    <div className='card shadow-lg' style={{ width: '22rem', margin: '10px' }}>
      <img
        src={`http://localhost:8000/storage/${product.image}`}
        alt={product.name}
      />
      <div className='card-body'>
        <h5 className='card-title'>{product.name_medicine}</h5>
        <p className='card-text'>{product.company_name}</p>
        <p className='card-text'>Price: {product.price}.SP</p>
        <p className='card-text'>Quantity: {product.quantety}</p>
      </div>
    </div>
  )
}

export default ProductCardAdmin
