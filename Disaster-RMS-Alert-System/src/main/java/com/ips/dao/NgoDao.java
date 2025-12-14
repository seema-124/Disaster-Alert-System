package com.ips.dao;

import com.ips.pojo.Ngo;

public interface NgoDao {
	
	public Ngo checkNgoCredentials(Ngo n);
	public boolean addNewNgo(Ngo n);
}
