import React, { Component, useContext }  from 'react';
// import { Redirect } from 'react-router-dom';
import Navbar from '../../components/Navbar'
import axios from "axios";
import { Link, NavLink } from 'react-router-dom';
import "./index.css"
import { AppContext } from '../../AppContext';
import API_BASE from '../../api';


class SignUp extends Component {
constructor(props) {
		super(props)
    

		this.state = {
			PhName: '',
			email: '',
      password:'',
      PhPhone:'',
      certificate:null,
      image:null,
      license:null,
      street_name:'',
      Area_name:'',
      Governorate_name:'',
      error:'',
      showPassword: false,
      role:'As pharmacy',
     
		}
     
    
	}
   tokeen = JSON.parse(localStorage.getItem("userData"))
   config = {
       headers: {
           "Accept": "application/json",
           'Authorization': `Bearer ${this.tokeen}`,
       }
   }
  togglePasswordVisibility = () => {
    this.setState((prevState) => ({
      showPassword: !prevState.showPassword,
    }));
  }; 
  handlecertFile =(e)=>{
    let certificate=e.target.files[0]
    this.setState({
      certificate:certificate
    })
  }
  handlelicFile =(e)=>{
    let License=e.target.files[0]
    this.setState({
      License:License
    })
  }
  handleimageFile =(e)=>{
    let Image=e.target.files[0]
    this.setState({
      Image:Image
    })
  }
handleForm = e => {
  let certificate=this.state.certificate;
  let license=this.state.license;
  let image=this.state.image;
  let PhName=this.state.PhName;
  let email=this.state.email;
  let PhPhone=this.state.PhPhone;
  let password=this.state.password;
  let street_name=this.state.street_name;
  let Area_name=this.state.Area_name;
  let Governorate_name=this.state.Governorate_name;
let formdata =new FormData()
if(this.state.role==="As pharmacy"){
  formdata.append('certificate',certificate)
  formdata.append('license',license)
  formdata.append('image',image)
  formdata.append('PhName',PhName)
  formdata.append('PhPhone',PhPhone)
  formdata.append('email',email)
  formdata.append('password',password)
  formdata.append('street_name',street_name)
  formdata.append('Area_name',Area_name)
  formdata.append('Governorate_name',Governorate_name)
        e.preventDefault();
          axios.post(
              `${API_BASE}requestJoinPharma`, 
              formdata,
              {headers:{
                'Accept': 'application/json',
                'Authorization': `Bearer ${this.tokeen}`
              }},
            )
            
            .then(response => {
              // access response.data in order to check formcarry response
              if(response.status){
                 this.props.history.push('/loadingpage')
              
                // handle success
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
else if(this.state.role==="As Store"){
  formdata.append('license',license)
  formdata.append('image',image)
  formdata.append('WaName',PhName)
  formdata.append('WaPhone',PhPhone)
  formdata.append('email',email)
  formdata.append('password',password)
  formdata.append('street_name',street_name)
  formdata.append('Area_name',Area_name)
  formdata.append('Governorate_name',Governorate_name)
        e.preventDefault();
          axios.post(
              `${API_BASE}requestJoinWarehouse`, 
              formdata,
              {headers:{
                'Accept': 'application/json',
                'Authorization': `Bearer ${this.tokeen}`
              }},
            )
            
            .then(response => {
              // access response.data in order to check formcarry response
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
        
      }
     
      handleFields =e=> this.setState({ [e.target.name]: e.target.value })
      
      
    render(){
        const { showPassword } = this.state;
     // Pharmacy Register
     if(this.state.role=="As pharmacy"){
      return (
        <div className="Signup">
   <div className="wrapperr">
     <form onSubmit={this.handleForm}>
       <h1>Register</h1>
       
       <div className="input-boxx">
         <input type="text" onChange={(e)=>this.setState({PhName:e.target.value})}  name="PhName"  placeholder="Pharmacy Name"  required/>
         <span>
         <i  class="bi bi-person mx-2 "></i>
         </span>
       </div>

       <div className="input-boxx">
         <input type="text" onChange={(e)=>this.setState({PhPhone:e.target.value})}  name="PhPhone" placeholder="Phone Number"  required/>
         <span>
         <i  class="bi bi-phone mx-2 "></i>
         </span>
       </div>

       
       <div className="input-boxx">
         <input type="text" onChange={(e)=>this.setState({email:e.target.value})}  name="email" placeholder="Email Address" required/>
         <span>
         <i  class="bi bi-envelope mx-2 "></i>
         </span>
       </div>

       <div className="input-boxx">
         <input type="text" onChange={(e)=>this.setState({street_name:e.target.value})}  name="street_name" placeholder="Street Name"  required/>
         <span>
         <i  class="bi bi-phone mx-2 "></i>
         </span>
       </div>

       <div className="input-boxx">
         <input type="text" onChange={(e)=>this.setState({Area_name:e.target.value})}  name="Area_name" placeholder="Area Name"  required/>
         <span>
         <i  class="bi bi-phone mx-2 "></i>
         </span>
       </div>

       <div className="input-boxx">
         <input type="text" onChange={(e)=>this.setState({Governorate_name:e.target.value})}  name="Governorate_name" placeholder="Governorate Name"  required/>
         <span>
         <i  class="bi bi-phone mx-2 "></i>
         </span>
       </div>

       <div className="input-boxx">
         <label id="label1">Certificate:</label>
         <input id="fileiiin"  type="file"onChange={(e)=>this.setState({certificate:e.target.files[0]})} name="certificate" placeholder="Certificate" required/>
        <span>
        <i id="icofo"  class="bi bi-folder mx-2 "></i>
         </span>
       </div>
         <label id="label2">License:</label>
       <div className="input-boxx">
         <input id="fileiin" type="file"  onChange={(e)=>this.setState({license:e.target.files[0]})} name="license" placeholder="License" required/>
         <span>
         <i  class="bi bi-folder mx-2 "></i>
         </span>
       </div>
       <label id="label3">Your Phrmacy Image:</label>
       <div className="input-boxx">
         <input id="fileiin" type="file" onChange={(e)=>this.setState({image:e.target.files[0]})} name="image" placeholder="Image" required/>
         <span>
         <i  class="bi bi-folder mx-2 "></i>
         </span>
       </div>
       <div className="input-boxx">
       <input type={showPassword ? 'text' : 'password'}  onChange={(e)=>this.setState({password:e.target.value})} name="password" placeholder="Password" required/>
         {showPassword ?<i onClick={this.togglePasswordVisibility} class="bi bi-eye mx-2" id="togglePassword"></i> : <i onClick={this.togglePasswordVisibility} class="bi bi-eye-slash mx-2" id="togglePassword"></i> }

       </div>
       <div className="">
      
        <select onChange={(e)=>this.setState({role:e.target.value})} className="selectt"><option className="opt" value="As pharmacy">As pharmacy</option>
         <option  className="opt" value="As Store">As store</option>
        
         </select>
        
       </div>

       <button className="getstart"  type="submit">Sign Up</button>
          </form>
    </div>
    </div>
   
     
     
   )
     }
      // Store Register
      else if(this.state.role=="As Store") {return (
        <div className="Signup">
        <div className="wrapperrr">
          <form onSubmit={this.handleForm}>
            <h1>Register</h1>
            {/* <div className="input-boxx">
              <input type="text" placeholder="Your Name" required/>
              <span>
              <i  class="bi bi-person mx-2 "></i>
              </span>
            </div> */}
            
            <div className="input-boxx">
              <input type="text" onChange={(e)=>this.setState({PhName:e.target.value})}  name="PhName"  placeholder="Warehouse Name"  required/>
              <span>
              <i  class="bi bi-person mx-2 "></i>
              </span>
            </div>
     
            <div className="input-boxx">
              <input type="text" onChange={(e)=>this.setState({PhPhone:e.target.value})}  name="PhPhone" placeholder="warehouse Number"  required/>
              <span>
              <i  class="bi bi-phone mx-2 "></i>
              </span>
            </div>
     
            
            <div className="input-boxx">
              <input type="text" onChange={(e)=>this.setState({email:e.target.value})}  name="email" placeholder="Email Address" required/>
              <span>
              <i  class="bi bi-envelope mx-2 "></i>
              </span>
            </div>
     
            <div className="input-boxx">
         <input type="text" onChange={(e)=>this.setState({street_name:e.target.value})}  name="street_name" placeholder="Street Name"  required/>
         <span>
         <i  class="bi bi-phone mx-2 "></i>
         </span>
       </div>

       <div className="input-boxx">
         <input type="text" onChange={(e)=>this.setState({Area_name:e.target.value})}  name="Area_name" placeholder="Area Name"  required/>
         <span>
         <i  class="bi bi-phone mx-2 "></i>
         </span>
       </div>

       <div className="input-boxx">
         <input type="text" onChange={(e)=>this.setState({Governorate_name:e.target.value})}  name="Governorate_name" placeholder="Governorate Name"  required/>
         <span>
         <i  class="bi bi-phone mx-2 "></i>
         </span>
       </div>


            <div className="input-boxx">
            <label id="label1W">License</label>
              <input id="fileinW" type="file" onChange={(e)=>this.setState({license:e.target.files[0]})} name="license" placeholder="License" required/>
              <span>
              <i  class="bi bi-folder mx-2 "></i>
              </span>
            </div>
            <div className="input-boxx">
            <label id="label2W">Your Warehouse Image</label>
              <input id="fileinW" type="file" onChange={(e)=>this.setState({image:e.target.files[0]})} name="image" placeholder="Image" required/>
              <span>
              <i  class="bi bi-folder mx-2 "></i>
              </span>
            </div>
            <div className="input-boxx">
            <input id="passWW" type={showPassword ? 'text' : 'password'}  onChange={(e)=>this.setState({password:e.target.value})} name="password" placeholder="Password" required/>
              {showPassword ?<i onClick={this.togglePasswordVisibility} class="bi bi-eye mx-2" id="togglePassword"></i> : <i onClick={this.togglePasswordVisibility} class="bi bi-eye-slash mx-2" id="togglePassword"></i> }
     
            </div>
            <div className="">
      
      <select onChange={(e)=>this.setState({role:e.target.value})} className="selecttt"><option className="opt" value="As pharmacy">As pharmacy</option>
       <option  className="opt" value="As Store">As store</option>
      
       </select>
      
     </div>
     
            <button className="getstart"  type="submit">Sign Up</button>
               </form>
         </div>
         </div>
      )
      }
   


    }
}


export default SignUp;
