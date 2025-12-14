package com.ips.pojo;

import javax.persistence.Column;
import javax.persistence.Entity;
import javax.persistence.GeneratedValue;
import javax.persistence.GenerationType;
import javax.persistence.Id;
import javax.persistence.Table;

@Entity
@Table(name ="HelpRequest")
public class HelpRequest {
	
	@Id
	@GeneratedValue (strategy = GenerationType.IDENTITY)
	private Long requestid;
	@Column(name = "incident_type")
	private String type;
	@Column(name = "location_details")	
	private String location;
	@Column(name = "urgency_level")
	private String urgency;
    @Column(name = "description_emergency")
    private String desEmg;
    @Column(name = "affected_people_count")
    private Integer affectedpeople;
    @Column(name = "nearby_landmark")
    private String nearbylandmark;
    @Column(name = "uploaded_image_path")
    private String UploadImage;
    
    private int volunteerId=0;
    private String status="pending";
	
	public HelpRequest() {
		super();
		// TODO Auto-generated constructor stub
	}	
	public HelpRequest(long requestid, String type, String location, String urgency, int volunteerId, String status,
			String desEmg, Integer affectedpeople, String nearbylandmark, String uploadImage) {
		super();
		this.requestid = requestid;
		this.type = type;
		this.location = location;
		this.urgency = urgency;
		this.volunteerId = volunteerId;
		this.status = status;
		this.desEmg = desEmg;
		this.affectedpeople = affectedpeople;
		this.nearbylandmark = nearbylandmark;
		UploadImage = uploadImage;
	}
	
	public String getDesEmg() {
		return desEmg;
	}
	public void setDesEmg(String desEmg) {
		this.desEmg = desEmg;
	}
	public Integer getAffectedpeople() {
		return affectedpeople;
	}
	public void setAffectedpeople(Integer affectedpeople) {
		this.affectedpeople = affectedpeople;
	}
	public String getNearbylandmark() {
		return nearbylandmark;
	}
	public void setNearbylandmark(String nearbylandmark) {
		this.nearbylandmark = nearbylandmark;
	}
	public String getUploadImage() {
		return UploadImage;
	}
	public void setUploadImage(String uploadImage) {
		UploadImage = uploadImage;
	}
	public int getVolunteerId() {
		return volunteerId;
	}
	public void setVolunteerId(int volunteerId) {
		this.volunteerId = volunteerId;
	}
	public String getStatus() {
		return status;
	}
	public void setStatus(String status) {
		this.status = status;
	}
	
	public Long getRequestid() {
		return requestid;
	}
	public void setRequestid(Long requestid) {
		this.requestid = requestid;
	}
	public String getType() {
		return type;
	}
	public void setType(String type) {
		this.type = type;
	}
	public String getLocation() {
		return location;
	}
	public void setLocation(String location) {
		this.location = location;
	}
	public String getUrgency() {
		return urgency;
	}
	public void setUrgency(String urgency) {
		this.urgency = urgency;
	}
	@Override
	public String toString() {
		return "HelpRequest [requestid=" + requestid + ", type=" + type + ", location=" + location + ", urgency="
				+ urgency + ", desEmg=" + desEmg + ", affectedpeople=" + affectedpeople + ", nearbylandmark="
				+ nearbylandmark + ", UploadImage=" + UploadImage + ", volunteerId=" + volunteerId + ", status="
				+ status + "]";
	}
	
	
}
