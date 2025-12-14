package com.ips.dao;

import com.ips.pojo.Citizen;

public interface CitizenDao{

	public Citizen checkCitizenCredentials(Citizen c);
	public boolean addNewCitizen(Citizen c);
}
