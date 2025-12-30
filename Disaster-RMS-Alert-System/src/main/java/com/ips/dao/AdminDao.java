package com.ips.dao;

import com.ips.pojo.Admin;

public interface AdminDao {
	
	public Admin checkAdminCredentials(Admin a);
	public void approveNgo(int ngoId);
}
