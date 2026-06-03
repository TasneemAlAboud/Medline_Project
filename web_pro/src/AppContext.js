import React, { createContext, useState, useEffect } from 'react';
import API_BASE from './api';

export const AppContext = createContext();
// إنشاء مزود context
export const AppProvider = ({ children }) => {
  const [name ,setname]=useState("");
  const [sidebaropen, setsidebaropen] = useState(false);
  const [IP, setIP]=useState(API_BASE);
  const [AcceptantPharmaciesLicenses, setAcceptantPharmaciesLicenses] = useState([]);
  const [deletedPharmaciesLicenses, setdeletedPharmaciesLicenses] = useState([]);
  const [AcceptantWarehouseLicenses, setAcceptantWarehouseLicenses] = useState([]);
  const [deletedWarehouseLicenses, setdeletedWarehouseLicenses]= useState([]);
  const [AcceptantCvDriverLicenses, setAcceptantCvDriverLicenses]= useState([]);
  const [deletedCvDriverLicenses, setdeletedCvDriverLicenses]= useState([]);
  const [acceptantshowpayph, setacceptantshowpayph]= useState([]);
  const [deletedshowpayph, setdeletedshowpayph] = useState([]);
  const [acceptantshowpaywa, setacceptantshowpaywa] = useState([]);
  const [deletedshowpaywa, setdeletedshowpaywa] = useState([]);
  const [Pharmaciescertificates, setPharmaciescertificates] = useState([]);
  const [products, setProducts] = useState([]);
  const [profile, setprofile] = useState([]);
  const [profilewa, setprofilewa] = useState([]);
  const [phAdmin, setPhAdmin] = useState([]);
  const [ongoingorders, setongoingorders] = useState([]);
  const[AcceptPHorders,setAcceptPHorders]=useState([]);
  const [acceptandorders, setacceptantorders] = useState([]);
  const [showFields, setshowFields] = useState(false);
  // const [role, setRole] = useState('');
  // const [isOpen, setIsOpen] = useState(false);
  // const [opencardindex, setopencardindex] = useState();
  // const [cartItems, setCartItems] = useState(initialCartItems);
 const [totalPrice, setTotalPrice] = useState(0);
 const [cart, setCart] = useState([]);
 const [imagefile, setImagefile] = useState([]);
 const [Message, setMessage] = useState([]);
 const [Phmedicines, setPhmedicines] = useState([]);
 const [Adminprofile, setAdminprofile] = useState([]);
 const [Complain, setComplain] = useState([]);
 const [acceptantLicenses, setcceptantLicenses] = useState([]);
// Function to remove item from cart
const removeFromCart = (itemId) => {
  const updatedCart = cart.filter(item => item.id !== itemId);
  setCart(updatedCart);
};
const removeFromPharmacieslicenses = (itemId) => {
  const updatedPharmacieslicenses = Pharmaciescertificates.filter(item => item.id !== itemId);
  setPharmaciescertificates(updatedPharmacieslicenses);
};
const AcceptPharmacieslicenses = (itemId) => {
  const updatedAcceptPharmacieslicenses = Pharmaciescertificates.filter(item => item.id === itemId);
  setcceptantLicenses(updatedAcceptPharmacieslicenses);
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

// Calculate total price
useEffect(() => {
  let totalPrice = 0;
  cart.forEach(item => {
    totalPrice += item.medicineprice * item.quantity;
  });
  setTotalPrice(totalPrice);
}, [cart]);
  // useEffect(() => {
  //   localStorage.setItem("shopping-cart", JSON.stringify(cartItems));
  // }, [cartItems]);

  // const cartQuantity = cartItems.reduce(
  //   (quantity, item) => item.quantity + quantity,
  //   0
  // );

  // const openCart = () => {
  //   setIsOpen(true);
  // };
  // const closeCart = () => {
  //   setIsOpen(false);
  // };
  const getItemQuantity = (id) => {
    return cart.find((item) => item.id === id)?.quantity || 0;
  };
  // const increaseCartQuantity = (id) => {
  //   setCartItems((currItems) => {
  //     if (currItems.find((item) => item.id === id) == null) {
  //       return [...currItems, { id, quantity: 1 }];
  //     } else {
  //       return currItems.map((item) => {
  //         if (item.id === id) {
  //           return { ...item, quantity: item.quantity + 1 };
  //         } else {
  //           return item;
  //         }
  //       });
  //     }
  //   });
  // };
  // const decreaseCartQuantity = (id) => {
  //   setCartItems((currItems) => {
  //     if (currItems.find((item) => item.id === id)?.quantity === 1) {
  //       return currItems.filter((item) => item.id !== id);
  //     } else {
  //       return currItems.map((item) => {
  //         if (item.id === id) {
  //           return { ...item, quantity: item.quantity - 1 };
  //         } else {
  //           return item;
  //         }
  //       });
  //     }
  //   });
  // };
  // const removeFromCartt = (id) => {
  //   setCartItems((currItems) => currItems.filter((item) => item.id !== id));
  // };
  // const updatesidebaropen = (newContent) => {
  //   setsidebaropen(newContent);
  // };
  // const updaterole = (newrole) => {
  //   setRole(newrole);
  // };

  return (
    <AppContext.Provider value={{sidebaropen,setsidebaropen,getItemQuantity,showFields,setshowFields,acceptantLicenses,setcceptantLicenses,Pharmaciescertificates,setPharmaciescertificates ,removeFromPharmacieslicenses,AcceptPharmacieslicenses,
      increaseQuantity,
      AcceptantPharmaciesLicenses,
      setAcceptantPharmaciesLicenses,
      deletedPharmaciesLicenses,
      setdeletedPharmaciesLicenses,
      AcceptantWarehouseLicenses,
      setAcceptantWarehouseLicenses,
      deletedWarehouseLicenses,
      setdeletedWarehouseLicenses,
      AcceptantCvDriverLicenses,
      setAcceptantCvDriverLicenses,
      deletedCvDriverLicenses,
      setdeletedCvDriverLicenses,
      acceptantshowpayph,
      setacceptantshowpayph,
      deletedshowpayph,
      setdeletedshowpayph,
      acceptantshowpaywa,
      setacceptantshowpaywa,
      deletedshowpaywa,
      setdeletedshowpaywa,
      Phmedicines,
      setPhmedicines,
      imagefile,
      Complain,
      setComplain,
      products,
      setProducts,
      ongoingorders,
      setongoingorders,
      AcceptPHorders,
      setAcceptPHorders,
      Adminprofile,
      setAdminprofile,
      phAdmin,
      acceptandorders,
      setacceptantorders,
      setPhAdmin,
      Message,
      setMessage,
      profile,
      profilewa,
      setprofile,
      setprofilewa,
      setImagefile,
      decreaseQuantity,
      removeFromCart,
      setCart,
      IP,
      setIP,
      cart,
      name,
      setname}}>
      {children}
    </AppContext.Provider>
  );
};