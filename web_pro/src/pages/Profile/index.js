import React, { Component } from 'react';
import axios from "axios";
import SignedInNavbar from '../../components/SignedInNav';
import { Link } from 'react-router-dom';
import "./index.css"
import API_BASE from '../../api';
class Profile extends Component {
    constructor(props) {
        super(props)
        this.state = {
            id: '',
            first_name: '',
            last_name: '',
            email: '',
            role: '',
            gender: '',
            phone: '',
            photo:'',
            balance:'',
            oreder_number:'',
            events:[],
            message:''
        }
    }
    tokeen = JSON.parse(localStorage.getItem("userData"))
    config = {
        headers: {
            "Accept": "application/json",
            'Authorization': `Bearer ${this.tokeen}`
        }
    }
    handleForm = e => {
  
        e.preventDefault();
          axios.post(
              `${API_BASE}profile/add-balance`, 
              this.state, 
              this.config
            )
            
            .then(response => {
              // access response.data in order to check formcarry response
              if(response.data.status){
            this.setState({
                message:response.data.message
            })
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
       
        handleFields =e=> this.setState({ [e.target.name]: e.target.value })



    componentDidMount() {
        // const id = response.data.user.id
        axios.get(
            `${API_BASE}profile/my-events`,
            this.config
        ).then (response => {
            if(response.status===200){
                this.setState({
                    events:response.data.Events
                })
            }
        })


        axios.get(
            `${API_BASE}profile/show`,
            this.config
        ).then(response => {
            if (response.status === 200) {
                this.setState({
                    id: response.data.user.id,
                    first_name: response.data.user.first_name,
                    last_name: response.data.user.last_name,
                    email: response.data.user.email,
                    role: response.data.user.role,
                    gender: response.data.user.gender,
                    phone: response.data.user.phone,
                    photo:response.data.user.photo
                })
            }
            else {
            }
        }

        )
            .catch(function (error) {
            });
    }
    render() {
        // 

        if (this.state.role === 'admin' && (localStorage.getItem('isLoggedIn'))) {
            return (
                <div className='bg-light ' style={{width:"1350px"}}>
                    <SignedInNavbar props={this.props} />
                <p className='display-6 text-center'>Control Panel</p>
                    <ul className="nav justify-content-center">
                    <li className="nav-item">
                        <Link className="nav-link btn btn-danger opacity-75 m-2  text-light" to='/usersinfo'>Users</Link>
                    </li>
                    <li className="nav-item">
                        <Link className="nav-link btn btn-danger opacity-75 m-2  text-light" to='/eventsinfo'>Events</Link>
                    </li>
                    <li className="nav-item">
                        <Link className="nav-link btn btn-danger opacity-75 m-2  text-light" to='/categoryinfo'>Category</Link>
                    </li>
                    </ul>

                    <div className='row justify-content-around p-3'>
                        <div className=" card shadow-lg w-25 h-25 col-lg-3 ">
                            <div className="card-body">
                                <div className="card-text fs-3 font-weight-light">
                                    <i className="bi bi-person-fill text-dark px-2 "></i>
                                    <span className='lead'>{this.state.first_name} {this.state.last_name}</span>
                                </div>
                            </div>
                        </div>

                        <div className="card shadow-lg w-25 h-25 col-lg-3">
                            <div className="card-body">
                                <div className="card-text fs-3 font-weight-light">
                                    <i className="bi bi-envelope-fill text-dark px-2"></i>
                                    <span className='lead'>{this.state.email}</span>
                                </div>
                            </div>
                        </div>

                        <div className="card  shadow-lg w-25 h-25 col-lg-3">
                            <div className="card-body">
                                <div className="card-text fs-3 font-weight-light">
                                    <i className="bi bi-gender-male text-dark px-2"></i>
                                    <span className='lead'>{this.state.gender}</span>
                                </div>
                            </div>
                        </div>

                    </div>
                    <div className='row justify-content-around p-2'>

                        <div className="card shadow-lg w-25 h-25 col-lg-3">
                            <div className="card-body">
                                <div className="card-text fs-3 font-weight-light">
                                    <i className="bi bi-person-fill text-dark px-2 "></i>
                                    <span className='lead'>{this.state.role}</span>
                                    <Link to='/addservice' className='btn btn-danger btn-sm opacity-75 text-center mx-3'>Add Service</Link>

                                </div>
                            </div>
                        </div>

                        <div className="card shadow-lg w-25 h-25 col-lg-3">
                            <div className="card-body">
                                <div className="card-text fs-3 font-weight-light">
                                    <i className="bi bi-telephone-fill text-dark px-2 "></i>
                                    <span className='lead'>{this.state.phone}</span>
                                </div>
                            </div>
                        </div>
                    </div>
                   
                    <form onSubmit={this.handleForm} className='p-5 needs-validation'>
            <label htmlFor="validationTooltipEmail" className="form-label">Money Order ID:</label>
            <div className="input-group has-validation mb-4">
            <span className="input-group-text">
                <i className="bi bi-list text-secondary"></i>
            </span>
            <input type="text"  className="form-control w-25" placeholder="Money Order" onChange={this.handleFields} name="order_number" id="validationTooltipEmail" aria-describedby="validationTooltipUsernamePrepend" required />
            
            <span className="input-group-text">
                <span className="tt" data-bs-placement="bottom" title="Enter an email address we can reply to.">
                <i className="bi bi-question-circle text-muted"></i>
                </span>
            </span>
            </div>
            <label htmlFor="validationTooltip03" className="form-label">Your Balance</label>
            <div className="mb-4 input-group">
            <span className="input-group-text">
                <i className="bi bi-coin text-secondary"></i>
            </span>
            <input type="number"  className="form-control w-25" placeholder="Your Balance" onChange={this.handleFields} name="balance" id="validationTooltip03" required/>
            
            <span className="input-group-text">
                <span className="tt" data-bs-placement="bottom" title="Pretty self explanatory really...">
                <i className="bi bi-question-circle text-muted"></i>
                </span>
            </span>
           
            
            </div>
            <div className=" text-center">
            <button type="submit" className="btn btn-danger opacity-75 shadow-lg w-50 text-light mx-5">Add Balance</button>         
            </div>
        </form>
        {this.state.message && <p className='lead p-3 text-center'>Your Balance {this.state.balance} {this.state.message}</p>}

        
          
                    <div className=''>
                        <p className='text-center lead'>_______________________________________________</p>

                        <p className='text-center lead'>Your Events</p>
            {this.state.events.map( event =>
                <div key={event.id} className=" ">
                   <table className="table table-striped">
                            <thead>
                                <tr>
                                <th scope="col">ID</th>
                                <th scope="col">Name</th>
                                <th scope="col">Date <i className="bi bi-calendar-week p-2"></i></th>
                                <th scope="col">Location <i className="bi bi-geo-alt-fill p-2"></i></th>
                                <th scope="col">Description</th>
                                </tr>
                            </thead>
                            <tbody>
                                <tr>
                                <th scope="row">{event.id}</th>
                                <td>{event.name}</td>
                                <td>{event.date}</td>
                                <td>{event.location}</td>
                                <td>{event.description}</td>
                                </tr>
                            </tbody>
                            </table>
                            <div className='row justify-content-center'>
                             <Link className='btn btn-danger col-lg-1 text-center m-3 opacity-75' to={{
                            pathname:'/category',
                            event_id:event.id
                        }}>Buy Service</Link>
                        <Link className='btn btn-danger col-lg-1 text-center m-3 opacity-75'  to={{
                            pathname:'/eventupdate',
                            event_id:event.id,
                            event_name:event.name,
                            event_gov:event.gov_id,
                            event_loc:event.location,
                            event_budget:event.budget,
                            event_date:event.date,
                            event_kind:event.kind,
                            event_type:event.type,
                            event_des:event.description,
                        }}>Edit Event</Link>
                        <button className='btn btn-danger col-lg-1 text-center m-3 opacity-75' onClick={
                             e => {
  
                                e.preventDefault();
                                  axios.delete(
                                      `${API_BASE}events/destroy/`+ event.id,
                                      this.config
                                    )
                                    
                                    .then(response => {
                                      // access response.data in order to check formcarry response
                                      if(response.data.status){
                                      this.setState({
                                          message:response.data.message
                                      })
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
                                
                        }>Delete Event</button>
                        </div>
            </div>)}    
        </div>
                    {/* <Footer /> */}

                </div>
            )
        }
        if (this.state.role === 'buyer' && (localStorage.getItem('isLoggedIn'))) {
            return (
                <div className='bg-light ' style={{width:"1350px",height:"1000px"}}>
                    <SignedInNavbar props={this.props} />
                    <p className='display-6 text-center'>Your Account info</p>
                    <div className='row justify-content-around p-3'>
                        <div className=" card shadow-lg w-25 h-25 col-lg-3 ">
                            <div className="card-body">
                                <div className="card-text fs-3 font-weight-light">
                                    <i className="bi bi-person-fill text-dark px-2 "></i>
                                    <span className='lead'>{this.state.first_name} {this.state.last_name}</span>
                                </div>
                            </div>
                        </div>

                        <div className="card shadow-lg w-25 h-25 col-lg-3">
                            <div className="card-body">
                                <div className="card-text fs-3 font-weight-light">
                                    <i className="bi bi-envelope-fill text-dark px-2"></i>
                                    <span className='lead'>{this.state.email}</span>
                                </div>
                            </div>
                        </div>

                        <div className="card  shadow-lg w-25 h-25 col-lg-3">
                            <div className="card-body">
                                <div className="card-text fs-3 font-weight-light">
                                    <i className="bi bi-gender-male text-dark px-2"></i>
                                    <span className='lead'>{this.state.gender}</span>
                                </div>
                            </div>
                        </div>

                    </div>
                    <div className='row justify-content-around p-2'>

                        <div className="card shadow-lg w-25 h-25 col-lg-3">
                            <div className="card-body">
                                <div className="card-text fs-3 font-weight-light">
                                    <i className="bi bi-person-fill text-dark px-2 "></i>
                                    <span className='lead'>{this.state.role}</span>
                                    {/* <Link to='/addservice' className='btn btn-danger btn-sm opacity-75 text-center mx-3'>Add Service</Link> */}

                                </div>
                            </div>
                        </div>

                        <div className="card shadow-lg w-25 h-25 col-lg-3">
                            <div className="card-body">
                                <div className="card-text fs-3 font-weight-light">
                                    <i className="bi bi-telephone-fill text-dark px-2 "></i>
                                    <span className='lead'>{this.state.phone}</span>
                                </div>
                            </div>
                        </div>
                        <form onSubmit={this.handleForm} className='p-5 needs-validation'>
            <label htmlFor="validationTooltipEmail" className="form-label">Money Order ID:</label>
            <div className="input-group has-validation mb-4">
            <span className="input-group-text">
                <i className="bi bi-list text-secondary"></i>
            </span>
            <input type="text"  className="form-control w-25" placeholder="Money Order" onChange={this.handleFields} name="order_number" id="validationTooltipEmail" aria-describedby="validationTooltipUsernamePrepend" required />
            
            <span className="input-group-text">
                <span className="tt" data-bs-placement="bottom" title="Enter an email address we can reply to.">
                <i className="bi bi-question-circle text-muted"></i>
                </span>
            </span>
            </div>
            <label htmlFor="validationTooltip03" className="form-label">Your Balance</label>
            <div className="mb-4 input-group">
            <span className="input-group-text">
                <i className="bi bi-coin text-secondary"></i>
            </span>
            <input type="number"  className="form-control w-25" placeholder="Your Balance" onChange={this.handleFields} name="balance" id="validationTooltip03" required/>
            
            <span className="input-group-text">
                <span className="tt" data-bs-placement="bottom" title="Pretty self explanatory really...">
                <i className="bi bi-question-circle text-muted"></i>
                </span>
            </span>
           
            
            </div>
            <div className=" text-center">
            <button type="submit" className="btn btn-danger opacity-75 shadow-lg w-50 text-light mx-5">Add Balance</button>         
            </div>
        </form>
        {this.state.message && <p className='lead p-3 text-center'>Your Balance {this.state.balance} {this.state.message}</p>}
        

                    </div>
                    <div className=''>
                        <p className='text-center lead'>_______________________________________________</p>

                        <p className='text-center lead'>Your Events</p>

            {this.state.events.map( event =>
                <div key={event.id} className=" ">
                   <table className="table table-striped">
                            <thead>
                                <tr>
                                <th scope="col">ID</th>
                                <th scope="col">Name</th>
                                <th scope="col">Date <i className="bi bi-calendar-week p-2"></i></th>
                                <th scope="col">Location <i className="bi bi-geo-alt-fill p-2"></i></th>
                                <th scope="col">Description</th>
                                </tr>
                            </thead>
                            <tbody>
                                <tr>
                                <th scope="row">{event.id}</th>
                                <td>{event.name}</td>
                                <td>{event.date}</td>
                                <td>{event.location}</td>
                                <td>{event.description}</td>
                                </tr>
                            </tbody>
                            </table>
                            <div className='row justify-content-center'>
                             <Link className='btn btn-danger col-lg-2 text-center m-3 opacity-75' to={{
                            pathname:'/category',
                            event_id:event.id
                        }}>Buy Service</Link>
                        <Link className='btn btn-danger col-lg-2 text-center m-3 opacity-75' to={{
                            pathname:'/eventupdate',
                            event_id:event.id,
                            event_name:event.name,
                            event_gov:event.gov_id,
                            event_loc:event.location,
                            event_budget:event.budget,
                            event_date:event.date,
                            event_kind:event.kind,
                            event_type:event.type,
                            event_des:event.description,
                        }}>Edit Event</Link><button className='btn btn-danger col-lg-1 text-center m-3 opacity-75' onClick={
                            e => {
 
                               e.preventDefault();
                                 axios.delete(
                                     `${API_BASE}events/destroy/`+ event.id,
                                     this.config
                                   )
                                   
                                   .then(response => {
                                     // access response.data in order to check formcarry response
                                     if(response.data.status){
                                     this.setState({
                                         message:response.data.message
                                     })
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
                               
                       }>Delete Event</button>
                        </div>
            </div>)}    
        </div>

                    {/* <Footer /> */}

                </div>
            )
        }


        if (this.state.role === 'vendor' && (localStorage.getItem('isLoggedIn'))) {
            return (
                <div className='bg-light ' style={{width:"1350px",height:"1000px"}}>
                    <SignedInNavbar props={this.props} />
                    <p className='display-6 text-center'>Your Account info</p>
                    <div className='row justify-content-around p-3'>
                        <div className=" card shadow-lg w-25 h-25 col-lg-3 ">
                            <div className="card-body">
                                <div className="card-text fs-3 font-weight-light">
                                    <i className="bi bi-person-fill text-dark px-2 "></i>
                                    <span className='lead'>{this.state.first_name} {this.state.last_name}</span>
                                </div>
                            </div>
                        </div>

                        <div className="card shadow-lg w-25 h-25 col-lg-3">
                            <div className="card-body">
                                <div className="card-text fs-3 font-weight-light">
                                    <i className="bi bi-envelope-fill text-dark px-2"></i>
                                    <span className='lead'>{this.state.email}</span>
                                </div>
                            </div>
                        </div>

                        <div className="card  shadow-lg w-25 h-25 col-lg-3">
                            <div className="card-body">
                                <div className="card-text fs-3 font-weight-light">
                                    <i className="bi bi-gender-male text-dark px-2"></i>
                                    <span className='lead'>{this.state.gender}</span>
                                </div>
                            </div>
                        </div>

                    </div>
                    <div className='row justify-content-around p-2'>

                        <div className="card shadow-lg w-25 h-25 col-lg-3">
                            <div className="card-body">
                                <div className="card-text fs-3 font-weight-light">
                                    <i className="bi bi-person-fill text-dark px-2 "></i>
                                    <span className='lead'>{this.state.role}</span>
                                    <Link to='/addservice' className='btn btn-danger btn-sm opacity-75 text-center mx-3'>Add Service</Link>

                                </div>
                            </div>
                        </div>

                        <div className="card shadow-lg w-25 h-25 col-lg-3">
                            <div className="card-body">
                                <div className="card-text fs-3 font-weight-light">
                                    <i className="bi bi-telephone-fill text-dark px-2 "></i>
                                    <span className='lead'>{this.state.phone}</span>
                                </div>
                            </div>
                        </div>
                        <form onSubmit={this.handleForm} className='p-5 needs-validation'>
            <label htmlFor="validationTooltipEmail" className="form-label">Money Order ID:</label>
            <div className="input-group has-validation mb-4">
            <span className="input-group-text">
                <i className="bi bi-list text-secondary"></i>
            </span>
            <input type="text"  className="form-control w-25" placeholder="Money Order" onChange={this.handleFields} name="order_number" id="validationTooltipEmail" aria-describedby="validationTooltipUsernamePrepend" required />
            
            <span className="input-group-text">
                <span className="tt" data-bs-placement="bottom" title="Enter an email address we can reply to.">
                <i className="bi bi-question-circle text-muted"></i>
                </span>
            </span>
            </div>
            <label htmlFor="validationTooltip03" className="form-label">Your Balance</label>
            <div className="mb-4 input-group">
            <span className="input-group-text">
                <i className="bi bi-coin text-secondary"></i>
            </span>
            <input type="number"  className="form-control w-25" placeholder="Your Balance" onChange={this.handleFields} name="balance" id="validationTooltip03" required/>
            
            <span className="input-group-text">
                <span className="tt" data-bs-placement="bottom" title="Pretty self explanatory really...">
                <i className="bi bi-question-circle text-muted"></i>
                </span>
            </span>
           
            
            </div>
            <div className=" text-center">
            <button type="submit" className="btn btn-danger opacity-75 shadow-lg w-50 text-light mx-5">Add Balance</button>         
            </div>
        </form>
        {this.state.message && <p className='lead p-3 text-center'>Your Balance {this.state.balance} {this.state.message}</p>}
                

                    </div>
                    <div className=''>
                        <p className='text-center lead'>_______________________________________________</p>

                        <p className='text-center lead'>Your Events</p>

            {this.state.events.map( event =>
                <div key={event.id} className=" ">
                   <table className="table table-striped">
                            <thead>
                                <tr>
                                <th scope="col">ID</th>
                                <th scope="col">Name</th>
                                <th scope="col">Date <i className="bi bi-calendar-week p-2"></i></th>
                                <th scope="col">Location <i className="bi bi-geo-alt-fill p-2"></i></th>
                                <th scope="col">Description</th>
                                </tr>
                            </thead>
                            <tbody>
                                <tr>
                                <th scope="row">{event.id}</th>
                                <td>{event.name}</td>
                                <td>{event.date}</td>
                                <td>{event.location}</td>
                                <td>{event.description}</td>
                                </tr>
                            </tbody>
                            </table>
                            <div className='row justify-content-center'>
                             <Link className='btn btn-danger col-lg-2 text-center m-3 opacity-75' to={{
                            pathname:'/category',
                            event_id:event.id
                        }}>Buy Service</Link>
                        <Link className='btn btn-danger col-lg-2 text-center m-3 opacity-75' to={{
                            pathname:'/eventupdate',
                            event_id:event.id,
                            event_name:event.name,
                            event_gov:event.gov_id,
                            event_loc:event.location,
                            event_budget:event.budget,
                            event_date:event.date,
                            event_kind:event.kind,
                            event_type:event.type,
                            event_des:event.description,
                        }}>edit event</Link>
                        <button className='btn btn-danger col-lg-1 text-center m-3 opacity-75' onClick={
                             e => {
  
                                e.preventDefault();
                                  axios.delete(
                                      `${API_BASE}events/destroy/`+ event.id,
                                      this.config
                                    )
                                    
                                    .then(response => {
                                      // access response.data in order to check formcarry response
                                      if(response.data.status){
                                      this.setState({
                                          message:response.data.message
                                      })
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
                                
                        }>Delete Event</button>
                        </div>
            </div>)}    
        </div>

                    {/* <Footer /> */}

                </div>
            )
        }

        if ((localStorage.getItem('isLoggedIn'))) {
            return (
                <div  className='bg-light ' style={{width:"1384px",height:"675px"}}>
                    <SignedInNavbar props={this.props} />
                    <div id="yourprofile">
                    <p  className='display-6 text-center'>Your Account info</p>
                    <div  className='row justify-content-around p-3'>
                        <div className=" card shadow-lg w-25 h-25 col-lg-3 ">
                            <div className="card-body">
                                <div className="card-text fs-3 font-weight-light">
                                    <i className="bi bi-person-fill text-dark px-2 "></i>
                                    <span className='lead'>{this.state.first_name} {this.state.last_name}</span>
                                </div>
                            </div>
                        </div>

                        <div className="card shadow-lg w-25 h-25 col-lg-3">
                            <div className="card-body">
                                <div className="card-text fs-3 font-weight-light">
                                    <i className="bi bi-envelope-fill text-dark px-2"></i>
                                    <span className='lead'>{this.state.email}</span>
                 

                                </div>
                            </div>
                        </div>

                        <div className="card  shadow-lg w-25 h-25 col-lg-3">
                            <div className="card-body">
                                <div className="card-text fs-3 font-weight-light">
                                    <i className="bi bi-gender-male text-dark px-2"></i>
                                    <span className='lead'>{this.state.gender}</span>
                                </div>
                            </div>
                        </div>

                    </div>
                    <div className='row justify-content-around p-2'>

                        <div className="card shadow-lg w-25 h-25 col-lg-3">
                            <div className="card-body">
                                <div className="card-text fs-3 font-weight-light">
                                    <i className="bi bi-person-fill text-dark px-2 "></i>
                                    <span className='lead'>{this.state.role}</span>
                                    {/* <Link to='/addservice' className='btn btn-danger btn-sm opacity-75 text-center mx-3'>Add Service</Link> */}

                                </div>
                            </div>
                        </div>

                        <div className="card shadow-lg w-25 h-25 col-lg-3">
                            <div className="card-body">
                                <div className="card-text fs-3 font-weight-light">
                                    <i className="bi bi-telephone-fill text-dark px-2 "></i>
                                    <span className='lead'>{this.state.phone}</span>
                                </div>
                            </div>
                        </div>
                        
       

                    {/* <Footer /> */}

               </div>
               </div>
               </div>
            )
        }

       
    }
}

export default Profile
