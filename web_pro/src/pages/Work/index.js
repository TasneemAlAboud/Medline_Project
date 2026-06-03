import React  from 'react';

const Work = () => {
    return (
        <section>
        <div className='container-xxl'>
            <div className="row justify-content-center align-items-center">
                    <h1 id="h1work" className='text-center display-8'>Easily Communicate and exchange between<br/> pharmacies and warehouses.</h1>
                </div>

                <div className="row justify-content-start align-items-center">
                    <h4 className='col-md-4 text-start display-6 px-4 mx-4'>pharmacies 
                        <p className='fs-4'>
                       You can browse medical warehoues and ask for a medical from any of them.
                        </p>
                    </h4>
                    </div>
                <div className="row justify-content-center align-items-center">
                    <h4 className='col-md-4 text-center display-6'>Medicines Warehouses
                    <p className='fs-4'>
                        You can handle pharmacies and sell them with drugs you have. 
                    </p>
                    </h4>
                    </div>
                <div className="row justify-content-end align-items-center">
                    <h4 className='col-md-4 text-end display-6 px-5 mx-1'>Sell and Purchase of medications
                    <p className='fs-4'>
                        Sell and purchase of medications between pharmacies and warehouses<br/> with lowest effort and costs.
                    </p>
                    </h4>
            </div>
            </div>
            

        
        </section>
    )
}

export default Work;