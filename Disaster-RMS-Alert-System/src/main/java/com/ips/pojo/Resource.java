package com.ips.pojo;

import javax.persistence.Entity;
import javax.persistence.GeneratedValue;
import javax.persistence.GenerationType;
import javax.persistence.Id;
import javax.persistence.Table;

@Entity
@Table(name ="resource")
public class Resource {

	@Id
	@GeneratedValue(strategy = GenerationType.IDENTITY)
	private String resourceid;
	private String type;
	private int quantity;
	private String availability;
	public Resource() {
		super();
		// TODO Auto-generated constructor stub
	}
	public Resource(String resourceid, String type, int quantity, String availability) {
		super();
		this.resourceid = resourceid;
		this.type = type;
		this.quantity = quantity;
		this.availability = availability;
	}
	public String getResourceid() {
		return resourceid;
	}
	public void setResourceid(String resourceid) {
		this.resourceid = resourceid;
	}
	public String getType() {
		return type;
	}
	public void setType(String type) {
		this.type = type;
	}
	public int getQuantity() {
		return quantity;
	}
	public void setQuantity(int quantity) {
		this.quantity = quantity;
	}
	public String getAvailability() {
		return availability;
	}
	public void setAvailability(String availability) {
		this.availability = availability;
	}
	@Override
	public String toString() {
		return "Resource [resourceid=" + resourceid + ", type=" + type + ", quantity=" + quantity + ", availability="
				+ availability + "]";
	}
	
	
	
}
