package com.ips.pojo;

import javax.persistence.Entity;
import javax.persistence.Id;
import javax.persistence.Table;

@Entity
@Table(name = "volunteer")
public class Volunteer {

    @Id
    private int volunteerid;
    private String name;
    private String phone;
    private String email;
    private String location;
    private String skills;
    private String availability;
    private String password;

    public Volunteer() {
        super();
    }

    public Volunteer(int volunteerid, String name, String phone, String email, String location, String skills,
            String availability, String password) {
		this.volunteerid = volunteerid;
		this.name = name;
		this.phone = phone;
		this.email = email;
		this.location = location;
		this.skills = skills;
		this.availability = availability;
		this.password = password;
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

	public int getVolunteerId() {
        return volunteerid;
    }

    public void setVolunteerId(int volunteerid) {
        this.volunteerid = volunteerid;
    }

    public String getName() {
        return name;
    }

    public void setName(String name) {
        this.name = name;
    }

    public String getPhone() {
        return phone;
    }

    public void setPhone(String phone) {
        this.phone = phone;
    }

    public String getLocation() {
        return location;
    }

    public void setLocation(String location) {
        this.location = location;
    }

    public String getSkills() {
        return skills;
    }

    public void setSkills(String skills) {
        this.skills = skills;
    }

    public String getAvailability() {
        return availability;
    }

    public void setAvailability(String availability) {
        this.availability = availability;
    }

    @Override
	public String toString() {
		return "Volunteer [volunteerid=" + volunteerid + ", name=" + name + ", phone=" + phone + ", email=" + email
				+ ", location=" + location + ", skills=" + skills + ", availability=" + availability + ", password="
				+ password + "]";
	}

}
