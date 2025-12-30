package com.ips.pojo;

import javax.persistence.Entity;
import javax.persistence.GeneratedValue;
import javax.persistence.GenerationType;
import javax.persistence.Id;
import javax.persistence.Table;

@Entity
@Table(name ="ngo")
public class Ngo {

	@Id
	@GeneratedValue(strategy = GenerationType.IDENTITY)
	private int ngoid;
	private String name;
	private String location;
	private String contact;
	private String email;
	private String password;
	private String status = "PENDING";
	
	public Ngo() {
		super();
		// TODO Auto-generated constructor stub
	}

	public Ngo(int ngoid, String name, String location, String contact, String email, String password, String status) {
		super();
		this.ngoid = ngoid;
		this.name = name;
		this.location = location;
		this.contact = contact;
		this.email = email;
		this.password = password;
		this.status = status;
	}
	
	public String getStatus() {
		return status;
	}

	public void setStatus(String status) {
		this.status = status;
	}

	public int getNgoid() {
		return ngoid;
	}

	public void setNgoid(int ngoid) {
		this.ngoid = ngoid;
	}

	public String getName() {
		return name;
	}

	public String getEmail() {
		return email;
	}

	public void setEmail(String email) {
		this.email = email;
	}

	public String getPassword() {
		return password;
	}

	public void setPassword(String password) {
		this.password = password;
	}

	public void setName(String name) {
		this.name = name;
	}

	public String getLocation() {
		return location;
	}

	public void setLocation(String location) {
		this.location = location;
	}

	public String getContact() {
		return contact;
	}

	public void setContact(String contact) {
		this.contact = contact;
	}

	@Override
	public String toString() {
		return "Ngo [ngoid=" + ngoid + ", name=" + name + ", location=" + location + ", contact=" + contact + ", email="
				+ email + ", password=" + password + ", status=" + status + "]";
	}
	
}
