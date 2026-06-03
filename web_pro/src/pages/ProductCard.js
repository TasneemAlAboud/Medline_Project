import React from "react"
import { Button, Container, Nav, Navbar as NavbarBs } from "react-bootstrap"
import FormatCurrency from "./FormatCurrency"
import { useContext } from "react"
import { AppContext } from "../AppContext"
import image2 from "../components/Assets/2a.jfif"
function ProductCard({ product, addToCart }) {
  const {
    getItemQuantity,
    increaseQuantity,
    decreaseQuantity,
    removeFromCart,
  } = useContext(AppContext)
  return (
    <div className="card shadow-lg" style={{ width: "22rem", margin: "10px" }}>
      <img
        src={`http://localhost:8000/storage/${product.image}`}
        className="card-img-top imgphar"
        style={{ width: "350px", height: "150px" }}
        alt={product.name}
      />
      <div className="card-body">
        <h5 className="card-title">{product.name_medicine}</h5>
        <p className="card-text">{product.company_name}</p>
        <p className="card-text">Price: {product.price}.SP</p>
        <p className="card-text">Quantity: {product.quantety}</p>
        {getItemQuantity(product.id) === 0 ? (
          <button
            className="btn btn-primary"
            onClick={() => addToCart(product)}>
            Add to Cart
          </button>
        ) : (
          <div
            className="d-flex align-items-center flex-column"
            style={{ gap: "0.5rem" }}>
            <div>
              <div
                className="d-flex align-items-center justify-content-center"
                style={{ gap: "0.5rem" }}>
                <Button onClick={() => decreaseQuantity(product.id)}>-</Button>
                <div>
                  <span className="fs-3">
                    {getItemQuantity(product.id)} in cart
                  </span>
                </div>
                <Button onClick={() => increaseQuantity(product.id)}>+</Button>
              </div>
              <div>
                <Button
                  variant="danger"
                  size="sm"
                  onClick={() => removeFromCart(product.id)}>
                  Remove
                </Button>
              </div>
            </div>
          </div>
        )}
      </div>
    </div>
  )
}

export default ProductCard
