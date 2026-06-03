import React, { Component } from "react"
import axios from "axios"
import { NavLink } from "react-router-dom"
import "./index.css"
import image1 from "../../components/Assets/11.jpg"
import logophar from "../../components/Assets/pharmacy-logo-with-caduceus-snake_859323-216.jpg"
import API_BASE from '../../api';
class AdminPharmacies extends Component {
	constructor(props) {
		super(props)
		this.state = {
			Pharmacies: [],
			color: false,
			OpenIndex: null,
		}
	}
	tokenn = JSON.parse(localStorage.getItem("userData"))
	config = {
		headers: {
			Accept: "application/json",
			Authorization: `Bearer ${this.tokenn}`,
		},
	}

	componentDidMount() {
		axios
			.get(`${API_BASE}showpharmawithaddress`, this.config)
			.then((res) => {
				if (res.status) {
					const pharmaciesWithColor = res.data.message.map((pharmacy) => {
						return { ...pharmacy, color: false }
					})
					this.setState({ Pharmacies: pharmaciesWithColor })
					//  this.setState({
					//   Pharmacies:res.data.message

					//  })
				} else {
				}
			})
			.catch(function (error) {
			})
	}

	render() {
		return (
			<section>
				<div className="container-xxl">
					<span id="span">
						<p id="textWarehouse" className="text-center container display-6">
							<img id="logophar" src={logophar} /> Pharmacies
						</p>
					</span>
					<div className="row">
						{this.state.Pharmacies.map((pharmacy, index) => (
							<div key={pharmacy.pharmacy.id} className="col-lg-4 p-4">
								<div className=" p-4">
									<div className="card shadow-lg ">
										<div>
											<img
												src={
													pharmacy.image
														? `http://localhost:8000/storage/${pharmacy.image}`
														: "/fallback.png"
												}
												alt="pharmacy"
											/>
											<div className="card-body">
												<i className="bi bi-Address"></i>{" "}
												<h5 id="Phname" className="card-title">
													{pharmacy.pharmacy.PhName}
												</h5>
												<div className="d-flex flex-row" id="divFav">
													<button
														id="btnFav"
														alt="recommended"
														onClick={() => {
															if (!pharmacy.color) {
																axios
																	.get(
																		`${API_BASE}addFavoretAdmin/` +
																			pharmacy.pharmacy.id,
																		this.config,
																	)
																	.then((res) => {
																		if (res.status) {
																			const updatePharmacies =
																				this.state.Pharmacies.map(
																					(item, idx) => {
																						if (idx === index) {
																							return {
																								...item,
																								color: !item.color,
																							}
																						}
																						return item
																					},
																				)
																			this.setState({
																				Pharmacies: updatePharmacies,
																				color: !this.state.color,
																				OpenIndex: index,
																			})
																		} else {
																		}
																	})
																	.catch(function (error) {
																	})
															}
															if (pharmacy.color) {
																axios
																	.get(
																		`${API_BASE}deletFavoretAdmin/` +
																			pharmacy.pharmacy.id,
																		this.config,
																	)
																	.then((res) => {
																		if (res.status) {
																			const updatePharmacies =
																				this.state.Pharmacies.map(
																					(item, idx) => {
																						if (idx === index) {
																							return {
																								...item,
																								color: !item.color,
																							}
																						}
																						return item
																					},
																				)
																			this.setState({
																				Pharmacies: updatePharmacies,
																				color: !this.state.color,
																				OpenIndex: index,
																			})
																		} else {
																		}
																	})
																	.catch(function (error) {
																	})
															}
														}}>
														{pharmacy.color && (
															<i id="icFav" className="bi bi-plus"></i>
														)}
														{!pharmacy.color && (
															<i id="" className="bi bi-plus text-dark "></i>
														)}
													</button>
												</div>
												<div className="d-flex flex-row" id="divphone">
													<i className="bi bi-telephone-fill "></i>{" "}
													<p id="Phphone" className="card-text">
														{pharmacy.pharmacy.PhPhone}
													</p>{" "}
												</div>
												<div className="d-flex flex-row" id="divphone">
													<i className="bi bi-geo-alt-fill  "></i>{" "}
													<p id="PhAddress" className="card-text">
														
														{pharmacy.pharmacy.Governorate_name}-
														{pharmacy.pharmacy.Area_name}
													</p>
												</div>
												<NavLink
													to={{
														pathname: "/showpharmamedicineadmin",
														pharma_id: pharmacy.pharmacy.id,
													}}>
													{" "}
													<button className="btn btn-danger opacity-75  mb-2">
														show details{" "}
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

export default AdminPharmacies
