import React, { useContext,useEffect,useState }  from 'react';
import axios from 'axios';
import Navbar from '../../components/Navbar';
import { NavLink,Link } from 'react-router-dom';
import { AppContext } from "../../AppContext";
import Footer from '../../components/Footer/index'
import Sidebar from '../../components/sidebar/Sidebar'
import { Card, Button } from 'react-bootstrap';
import './index.css'
import image1 from '../../components/Assets/1a.jfif';
import log from '../../components/Assets/mid.png';

export const ShowMedicine = () => {
    const {sidebaropen ,setsidebaropen}=useContext(AppContext);
    const {showFields ,setshowFields}=useContext(AppContext);
    const {Phmedicines ,setPhmedicines}=useContext(AppContext);
    const {imagefile ,setImagefile}=useContext(AppContext);
    const {IP ,setIP}=useContext(AppContext);
    const {name ,setname}=useContext(AppContext);
    const state = {  medicines:[],
}
const tokeen = JSON.parse(localStorage.getItem("userData"))
   const config = {
        headers: {
            "Accept": "application/json",
            'Authorization': `Bearer ${tokeen}`,
        }
    }
    const[ openFieldIndex,setopenFieldIndex]=useState(null);
  const  addFieldInCard = (cardIndex) => {
      let to=JSON.parse(localStorage.getItem('userData'))
      this.setState({
        openFieldIndex: cardIndex,
        token2:to
      });
    };
    
    const  closeFieldInCard = () => {
      this.setState({
        openFieldIndex: null,
      });
    };
    useEffect(() => {
        // الشيفرة التي تريد تنفيذها عند تحميل المكون
        if(localStorage.getItem("role")==3){
            axios.get(
                IP+"showmedicinephbyid/"+localStorage.getItem("id"),
                config
               ).then(res=>    {
                if(res.status){
                    setPhmedicines(res.data);
                //    
                }else{
                }
                   
                   
                }).catch(function (error) {
                    });
        }
       else if(localStorage.getItem("role")==2){
            axios.get(
                IP+"showmedicinewabyid/"+localStorage.getItem("id"),
                config
               ).then(res=>    {
                if(res.status){
                    setPhmedicines(res.data);
                //    
                }else{
                }
                   
                   
                }).catch(function (error) {
                    });
        }
        
      
           
      },[]);
 // قائمة الاعتماديات فارغة
const handlecloseClick =(e)=> {
    e.preventDefault();
    const nameInput=document.getElementById('name_medicine');
    const companyInput=document.getElementById('name_company');
    const priceInput=document.getElementById('price');
    const quantityInput=document.getElementById('quantety');
    const imageInput=document.getElementById('image');
    // if(nameInput.value!='' && companyInput.value!='' && priceInput.value!='' && quantityInput.value!=''&& imageInput.value!=''){
        let formdata =new FormData()
        if(localStorage.getItem("role")==3){
            formdata.append('name_medicine',nameInput.value)
            formdata.append('name_company',companyInput.value)
            formdata.append('price',priceInput.value)
            formdata.append('quantety',quantityInput.value)
            formdata.append('image',imagefile)
    axios.post(
        IP+'addMedicinPh', 
        formdata,
        {headers:{
            'Accept': 'application/json',
            'Authorization': `Bearer ${tokeen}`
          }},
      )
      
      .then(res => {
        // access response.data in order to check formcarry response
        if(res.status){
            axios.get(
              IP+"showmedicinephbyid/"+localStorage.getItem("id"),
                config
               ).then(res=>    {
                if(res.status){
                    setPhmedicines(res.data);
                //    
                }else{
                }
                   
                   
                }).catch(function (error) {
                    });
        } else {
        //   handle error
          this.setState({
            error:res.data.message
          })
        }
    
      })
      .catch(function (error) {
      });
        }
        else if(localStorage.getItem("role")==2){
            formdata.append('name_medicine',nameInput.value)
            formdata.append('name_company',companyInput.value)
            formdata.append('price',priceInput.value)
            formdata.append('quantety',quantityInput.value)
            formdata.append('image',imagefile)
    axios.post(
        IP+'addMedicinWa', 
        formdata,
        {headers:{
            'Accept': 'application/json',
            'Authorization': `Bearer ${tokeen}`
          }},
      )
      
      .then(res => {
        // access response.data in order to check formcarry response
        if(res.status){
            axios.get(
                IP+"showmedicinewabyid/"+localStorage.getItem("id"),
                config
               ).then(res=>    {
                if(res.status){
                    setPhmedicines(res.data);
                //    
                }else{
                }
                   
                   
                }).catch(function (error) {
                    });
        } else {
        //   handle error
          this.setState({
            error:res.data.message
          })
        }
    
      })
      .catch(function (error) {
      });
        }
       
  

 nameInput.value='';
 companyInput.value='';
 priceInput.value='';
 quantityInput.value='';
 imageInput.value='';

 setshowFields(false);
    
   e.preventDefault();
 }
 const [count, setCount] = useState(0);
 const [showquantity, setshowquantity] = useState(false);
 const [step, setStep] = useState(1);

 const increment = (id) => {
  if(localStorage.getItem("role")==3){
    axios.post(
    IP+'plusQuantetyPharma/'+id, 
      {quantety:step},
       config
    )

    .then(res => {
    // access response.data in order to check formcarry response
    if(res.status){
        axios.get(
          IP+"showmedicinephbyid/"+localStorage.getItem("id"),
            config
          ).then(res=>    {
            if(res.status){
                setPhmedicines(res.data);
            //    
            }else{
            }
              
              
            }).catch(function (error) {
                });
    } else {
    //   handle error
      this.setState({
        error:res.data.message
      })
    }

    })
    .catch(function (error) {
    });
    }
    else if(localStorage.getItem("role")==2){
      axios.post(
        IP+'plusQuantetyWarehouse/'+id, 
        {quantety:step},
       config
      )

    .then(res => {
    // access response.data in order to check formcarry response
    if(res.status){
        axios.get(
            IP+"showmedicinewabyid/"+localStorage.getItem("id"),
            config
          ).then(res=>    {
            if(res.status){
                setPhmedicines(res.data);
            //    
            }else{
            }
              
              
            }).catch(function (error) {
                });
    } else {
    //   handle error
      this.setState({
        error:res.data.message
      })
    }

    })
    .catch(function (error) {
    });
}
 };

 const decrement = (id) => {
  if(localStorage.getItem("role")==3){
    axios.post(
    IP+'minusQuantetyPharma/'+id, 
      {quantety:step},
       config
    )

    .then(res => {
    // access response.data in order to check formcarry response
    if(res.status){
        axios.get(
          IP+"showmedicinephbyid/"+localStorage.getItem("id"),
            config
          ).then(res=>    {
            if(res.status){
                setPhmedicines(res.data);
            //    
            }else{
            }
              
              
            }).catch(function (error) {
                });
    } else {
    //   handle error
      this.setState({
        error:res.data.message
      })
    }

    })
    .catch(function (error) {
    });
    }
    else if(localStorage.getItem("role")==2){
      axios.post(
        IP+'minusQuantetyWarehouse/'+id, 
        {quantety:step},
       config
      )

    .then(res => {
    // access response.data in order to check formcarry response
    if(res.status){
        axios.get(
            IP+"showmedicinewabyid/"+localStorage.getItem("id"),
            config
          ).then(res=>    {
            if(res.status){
                setPhmedicines(res.data);
            //    
            }else{
            }
              
              
            }).catch(function (error) {
                });
    } else {
    //   handle error
      this.setState({
        error:res.data.message
      })
    }

    })
    .catch(function (error) {
    });
}
 };
 const Editquantity =(index) =>{
setshowquantity(true);
setopenFieldIndex(index)
 }
 const close =()=>{
   setshowquantity(false)
 }
 
  return (
    
    <div className='medicine'>
        <div className="si">
       {sidebaropen && <Sidebar />}
       </div>
    <div className="navv">
    <nav className="navbar navbar-expand-md ">
            <div className="container-xxl ">

                <Link className="navbar-brand " >
                    <button onClick={()=>{setsidebaropen(true)}} className="listbtn">
                <i class="bi bi-list list"></i>
                </button>
                <img id="imglogo"src={log}alt="Logo Image" /> 
                    <span id="GoPharme" className=" fw-bold">
                        GoPharme
                    </span>
                </Link>
                <button className="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#main-nav" aria-controls="main-nav" aria-expanded="false" aria-label="Toggle navigation">
                    <span className="navbar-toggler-icon"></span>
                </button>

                <div id="link" className="collapse navbar-collapse justify-content-end align-center" id="main-nav">
                    <ul className="navbar-nav">
                   
                        <li className='nav-item'>
                                <NavLink className='nav-link text-light mx-2  rounded-pill fw-light' to='/profile'><i id="proic" class="bi bi-person-fill"></i></NavLink>
                            </li>
                        <li className="nav-item">
                        <NavLink className="nav-link text-light mx-2  rounded-pill fw-light" to='/'><i class="bi bi-bell"></i></NavLink>
                        </li>
                      
                    </ul>
                </div>
            </div>
        </nav>
        </div>

        
       <div className="container">
      <div className='row justify-content-start mediciine-content'>
      <h1 className='titleM'>My Medicines</h1>
      <div className="Searchdiv"><form onSubmit={(e)=>{e.preventDefault();
                if(localStorage.getItem("role")==3){
                  if(name===""){
                    axios.get(
                      IP+"showmedicinephbyid/"+localStorage.getItem("id"),
                      config
                     ).then(res=>    {
                      if(res.status){
                          setPhmedicines(res.data);
                      //    
                      }else{
                      }
                         
                         
                      }).catch(function (error) {
                          });
                  }
                  else{
                    axios.post(
                      IP+"searchphmedicin",
                      {name:name,id_pharma:localStorage.getItem("id")},
                      config
                    )
                    
                    .then(response => {
                      // access response.data in order to check formcarry response
                      if(response.status===200){
                      setPhmedicines(response.data)
                    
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
                  }
                   
                }
                 
                  else if(localStorage.getItem("role")==2){
                    if(name===""){
                      axios.get(
                        IP+"showmedicinewabyid/"+localStorage.getItem("id"),
                        config
                       ).then(res=>    {
                        if(res.status){
                            setPhmedicines(res.data);
                        //    
                        }else{
                        }
                           
                           
                        }).catch(function (error) {
                            });
                    }else{
                      axios.post(
                        IP+"searchwamedicin",
                        {name:name,id_warehouse:localStorage.getItem("id")},
                        config
                      )
                      
                      .then(response => {
                        // access response.data in order to check formcarry response
                        if(response.status===200){
                        setPhmedicines(response.data)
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
                    }
                  
                  }
                  
                  }}> <input onChange={(e)=>setname(e.target.value)} name="name"id="name" className="Search" type="text" placeholder="Search......."/><span><i id="icSearch" class="bi bi-search"></i></span></form></div>
     
      <button id="btadds" className="btn btn-danger opacity-75 btn-lg w-20  text-light" onDoubleClick={()=>{setshowFields(false)}} onClick={()=>{setshowFields(true)}}><i class="bi bi-plus"></i>  Add medicine </button>
      {Phmedicines.map((item, index) => (
      <Card id="carrd" className="my-4">medicine {index+1}
        <Card.Body id="cardbody">
            <div key={index}>
                 <img id="imagemediciine" src={`http://localhost:8000/storage/${(item.image).replace(/["]/g, '')}`}/>
               
              <Card.Title id="texttitle">Name: {item.name_medicine}</Card.Title>
              
              </div>
              <button id="btttdelete"className='btn btn-danger opacity-75 btn-lg w-10 m-1' onClick={
             e => {
            
                e.preventDefault();
                if(localStorage.getItem("role")==3){
                    axios.delete(
                        IP+"deleteMedicinePharma/"+item.id,
                        config
                      )
                      
                      .then(response => {
                        // access response.data in order to check formcarry response
                        if(response.status===200){
                        axios.get(
                          IP+"showmedicinephbyid/"+localStorage.getItem("id"),
                          config
                         ).then(res=>    {
                          if(res.status){
                              setPhmedicines(res.data);
                          //    
                          }else{
                          }
                             
                             
                          }).catch(function (error) {
                              });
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
                }
                 
                  else if(localStorage.getItem("role")==2){
                    axios.delete(
                        IP+"deleteMedicineWarehouse/"+item.id,
                        config
                      )
                      
                      .then(response => {
                        // access response.data in order to check formcarry response
                        if(response.status===200){
                        axios.get(
                          IP+"showmedicinewabyid/"+localStorage.getItem("id"),
                          config
                         ).then(res=>    {
                          if(res.status){
                              setPhmedicines(res.data);
                          //    
                          }else{
                          }
                             
                             
                          }).catch(function (error) {
                              });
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
                  }
                
                 }
                
        }><i class="bi bi-trash"></i></button>
      
      {showquantity==true && openFieldIndex==index &&(
          <div>
               
          <div id="quantitydiv"
          className="d-flex flex-row justify-content-center "
          style={{ gap: "0.5rem" }}
        >
             <Button onClick={() => decrement(item.id)}>Dec</Button>
                  <div>
                  <input id="quantity"
              type="number"
              value={step}
              onChange={(e) => setStep(parseInt(e.target.value))}
            />
                  </div>
                  <Button onClick={() => increment(item.id)}>Inc</Button>
                  <Button className="btn btn-primary" onClick={()=>close()} >Close</Button>
                </div>
                
                
                </div>
                
      )}
      {((openFieldIndex!==index) || (openFieldIndex==index&& showquantity==false) )&&(
        <div id="quantitydiv"
        className="d-flex flex-row justify-content-center "
        style={{ gap: "0.5rem" }}>
         <button className="btn btn-primary" onClick={()=>Editquantity(index)} >Edit Quantity</button>
         </div>
      )}
              <Card.Text id="textcardC"> Company: {item.name_company}</Card.Text>
              <Card.Text id="textcardP"> Price: {item.price}.SP</Card.Text>
             {localStorage.getItem("role")==3 && (<Card.Text id="textcardQ">Quantity: {item.quantety}</Card.Text>)} 
             {localStorage.getItem("role")==2 && (<Card.Text id="textcardQ">Quantity: {item.quantety}</Card.Text>)} 
              
          
          
          </Card.Body>
          </Card>
          ))}

     
      </div>
      </div>
      

      { showFields && (

    
        <div id="form" className="col-lg-6">
        
        <form  className='p-5 needs-validation'>
            <label htmlFor="validationTooltipEmail" className="form-label">Your Medicine Name:</label>
            <div className="input-group has-validation mb-4">
            <span className="input-group-text">
                <i className="bi bi-file-text-secondary"></i>
            </span>
            <input type="text"  className="form-control" placeholder="Your Medicine Name"id="name_medicine" required />
            </div>
            <label htmlFor="validationTooltipEmail" className="form-label"> Medicine Company Name:</label>
            <div className="input-group has-validation mb-4">
            <span className="input-group-text">
                <i className="bi bi-file-text-secondary"></i>
            </span>
            <input type="text"  className="form-control" placeholder="Medicine Company Name" id="name_company" required />
            </div>
            <label htmlFor="validationTooltipEmail" className="form-label">Your Medicine Price:</label>
            <div className="input-group has-validation mb-4">
            <span className="input-group-text">
                <i className="bi bi-file-text-secondary"></i>
            </span>
            <input type="text"  className="form-control" placeholder="Your Medicine Price"id="price" required />
            </div>
            <label htmlFor="validationTooltipEmail" className="form-label">Your Medicine Quantity:</label>
            <div className="input-group has-validation mb-4">
            <span className="input-group-text">
                <i className="bi bi-file-text-secondary"></i>
            </span>
            <input type="text"  className="form-control" placeholder="Your Medicine Quantity"id="quantety" required />
            </div>
            <label htmlFor="validationTooltipEmail" className="form-label">Your Medicine Image:</label>
            <div className="input-group has-validation mb-4">
            <span className="input-group-text">
                <i className="bi bi-file-text-secondary"></i>
            </span>
            <input type="file" onChange={(e)=>setImagefile(e.target.files[0])} className="form-control" placeholder="Your Medicine image"id="image" required />
            </div>
            <div className=" text-center">
            <button onClick={(e)=>handlecloseClick(e)} className="btn btn-danger opacity-75 shadow-lg w-50 text-light mx-5"  >Add</button>         
            </div>
        </form>
        </div>
        
        )}
      </div>
     
  )
}
