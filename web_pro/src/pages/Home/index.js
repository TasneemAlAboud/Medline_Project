import React from 'react';
import { Link } from 'react-router-dom';
import Footer from '../../components/Footer/index'
import Work from '../../pages/Work/index'
import './index.css'
import logo from '../../components/Assets/mid.png'

const Home = () => {

  return (

     <div>
     <div className='home'>
     <nav className="navbar navbar-expand-md ">
             <div className="container-xxl ">

                 <Link className="navbar-brand" to="/">
                 <img id="imglogo"src={logo}alt="Logo Image" /> 
                     <span id="GoPharme" className=" fw-bold">
                         GoPharme
                     </span>
                 </Link>
                 <button className="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#main-nav" aria-controls="main-nav" aria-expanded="false" aria-label="Toggle navigation">
                     <span className="navbar-toggler-icon"></span>
                 </button>

                 <div id="link" className="collapse navbar-collapse justify-content-end align-center">
                     <ul className="navbar-nav">
                   
                        
                     </ul>
                 </div>
             </div>
         </nav>

       <div className='overlay'>
        <div className="container">
       <div className='home-content'>
       <h1 className='title'>Welcome to our medication delivery platform</h1>
         <p>where we combine convenience and ease to meet your medical needs with comfort and efficiency. We are here to provide you with the best services in delivering medications between pharmacies and medical warehouses, with a professional and trustworthy team to ensure that the medications reach your doorstep as quickly as possible. Join us today and enjoy a unique shopping experience that meets all your health needs.</p>
         <Link to='/login'><button className='btn2 opacity-hover'>Get Started ! </button></Link>
       </div>
       </div>
       </div>
       </div>
       <section className="showpharmacy">
         <Work/>
         <Footer/>
       </section>
       </div>
     
  )
}

export default Home