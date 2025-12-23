package com.ips.pojo;

import javax.persistence.Table;

@Table(name = "NearByAlert")
public class NearByAlert {
	
	
    private String type;
    private String severity;
    private Double lat;
    private Double lon;
    private String description;
    private String createdAt;
    private double distance;
    
	public NearByAlert() {
		super();
		// TODO Auto-generated constructor stub
	}

	public NearByAlert( String type, String severity, Double lat, Double lon, String description,
			String createdAt, Double distance) {
		super();
		this.type = type;
		this.severity = severity;
		this.lat = lat;
		this.lon = lon;
		this.description = description;
		this.createdAt = createdAt;
		this.distance= distance;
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
	

	public String getCreatedAt() {
		return createdAt;
	}

	public void setCreatedAt(String createdAt) {
		this.createdAt = createdAt;
	}
	

	public double getDistance() {
		return distance;
	}

	public void setDistance(double distance) {
		this.distance = distance;
	}

	@Override
	public String toString() {
		return "NearByAlert [type=" + type + ", severity=" + severity + ", lat=" + lat + ", lon=" + lon
				+ ", description=" + description + ", createdAt=" + createdAt + ", distance=" + distance + "]";
	}

	
		
}
