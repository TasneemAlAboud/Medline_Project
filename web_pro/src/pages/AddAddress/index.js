import React, { Component, useContext }  from 'react';
// import { Redirect } from 'react-router-dom';
import Navbar from '../../components/Navbar'
import axios from "axios";
import "./index.css"
import API_BASE from '../../api';

class AddAddress extends Component {
constructor(props) {
		super(props)
		this.state = {
			street_name: '',
			Area_name: '',
      Governorate_name:'',
      error:'',
		}
	}
   tokeen = JSON.parse(localStorage.getItem("userData"))
   config = {
       headers: {
           "Accept": "application/json",
           'Authorization': `Bearer ${this.tokeen}`,
       }
   }

handleForm = e => {
  
        e.preventDefault();
          axios.post(
              `${API_BASE}addAddressPharma`, 
              this.state,
              {headers:{
                'Accept': 'application/json',
                'Authorization': `Bearer ${this.tokeen}`
              }},
            )
            
            .then(response => {
              if(response.status){
                 this.props.history.push('/loadingpage')

              } else {
                // handle error
                this.setState({
                  error:response.data.message
                })
              }
       
            })
            .catch(function (error) {
            });
          
          e.preventDefault();
        
      }
     
      handleFields =e=> this.setState({ [e.target.name]: e.target.value })
      
      
    render(){
   
      return (
        <div className="address">
        <div className="wrapperrr">
          <form onSubmit={this.handleForm}>
            <h1>Address</h1>
            
            <div className="input-boxx">
              <input type="text" onChange={(e)=>this.setState({street_name:e.target.value})}  name="street_name"  placeholder="Street Name"  required/>
              <span>
              <i  class="bi bi-person mx-2 "></i>
              </span>
            </div>
     
            <div className="input-boxx">
              <input type="text" onChange={(e)=>this.setState({Area_name:e.target.value})}  name="Area_name" placeholder="Area Name"  required/>
              <span>
              <i  class="bi bi-phone mx-2 "></i>
              </span>
            </div>
     
            
            <div className="input-boxx">
              <input type="text" onChange={(e)=>this.setState({Governorate_name:e.target.value})}  name="Governorate_name" placeholder="Governorate Name" required/>
              <span>
              <i  class="bi bi-envelope mx-2 "></i>
              </span>
            </div>

            <button className="getstart"  type="submit">Confirm</button>
               </form>
         </div>
         </div>
      )
      }
   
    }
export default AddAddress;
