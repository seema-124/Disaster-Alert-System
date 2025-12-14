package com.ips.pojo;

import javax.persistence.Entity;
import javax.persistence.GeneratedValue;
import javax.persistence.GenerationType;
import javax.persistence.Id;
import javax.persistence.Table;

@Entity
@Table(name ="citizen")
public class Citizen {
	
	@Id
	@GeneratedValue(strategy = GenerationType.IDENTITY)
	private int citizenid;
	private String name;
	private String address;
	private String status;
	private String email;
	private String phone;
	private String password;
	
	public Citizen() {
		super();
		// TODO Auto-generated constructor stub
	}
	public Citizen(int citizenid, String name, String address, String status, String email, String phone,
			String password) {
		super();
		this.citizenid = citizenid;
		this.name = name;
		this.address = address;
		this.status = status;
		this.email = email;
		this.phone = phone;
		this.password = password;
	}
	public int getCitizenid() {
		return citizenid;
	}
	public void setCitizenid(int citizenid) {
		this.citizenid = citizenid;
	}
	public String getName() {
		return name;
	}
	public void setName(String name) {
		this.name = name;
	}
	public String getAddress() {
		return address;
	}
	public void setAddress(String address) {
		this.address = address;
	}
	public String getEmail() {
		return email;
	}
	public void setEmail(String email) {
		this.email = email;
	}
	public String getPhone() {
		return phone;
	}
	public void setPhone(String phone) {
		this.phone = phone;
	}
	public String getPassword() {
		return password;
	}
	public void setPassword(String password) {
		this.password = password;
	}
	public String getStatus() {
		return status;
	}
	public void setStatus(String status) {
		this.status = status;
	}
	@Override
	public String toString() {
		return "Citizen [citizenid=" + citizenid + ", name=" + name + ", address=" + address + ", status=" + status
				+ ", email=" + email + ", phone=" + phone + ", password=" + password + "]";
	}
	
	
}
