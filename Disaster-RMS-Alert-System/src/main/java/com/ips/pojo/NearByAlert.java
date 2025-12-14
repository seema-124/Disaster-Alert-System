package com.ips.pojo;

import javax.persistence.Entity;
import javax.persistence.GeneratedValue;
import javax.persistence.GenerationType;
import javax.persistence.Id;
import javax.persistence.Table;

@Entity
@Table(name = "NearByAlert")
public class NearByAlert {
	
	@Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;
    private String type;
    private String severity;
    private Double lat;
    private Double lon;
    private String description;
    private String timestamp;
	
	public NearByAlert() {
		super();
		// TODO Auto-generated constructor stub
	}

	public NearByAlert(Long id, String type, String severity, Double lat, Double lon, String description,
			String timestamp) {
		super();
		this.id = id;
		this.type = type;
		this.severity = severity;
		this.lat = lat;
		this.lon = lon;
		this.description = description;
		this.timestamp = timestamp;
	}
	
	public String getTimestamp() {
		return timestamp;
	}

	public void setTimestamp(String timestamp) {
		this.timestamp = timestamp;
	}

	public Long getId() {
		return id;
	}

	public void setId(Long id) {
		this.id = id;
	}

	public String getType() {
		return type;
	}

	public void setType(String type) {
		this.type = type;
	}

	public String getSeverity() {
		return severity;
	}

	public void setSeverity(String severity) {
		this.severity = severity;
	}

	public Double getLat() {
		return lat;
	}

	public void setLat(Double lat) {
		this.lat = lat;
	}

	public Double getLon() {
		return lon;
	}

	public void setLon(Double lon) {
		this.lon = lon;
	}

	public String getDescription() {
		return description;
	}

	public void setDescription(String description) {
		this.description = description;
	}

	@Override
	public String toString() {
		return "NearByAlert [id=" + id + ", type=" + type + ", severity=" + severity + ", lat=" + lat + ", lon=" + lon
				+ ", description=" + description + ", timestamp=" + timestamp + "]";
	}
}
