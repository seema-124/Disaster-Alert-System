package com.ips.daoimpl;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.orm.hibernate5.HibernateTemplate;
import org.springframework.stereotype.Component;

import com.ips.dao.AdminDao;
import com.ips.pojo.Admin;

@Component
public class AdminDaoImpl implements AdminDao{

	private HibernateTemplate hTemplate;

	   @Autowired
		public void sethTemplate(HibernateTemplate hTemplate) {
			this.hTemplate = hTemplate;
		}

	   @Override
		public Admin checkAdminCredentials(Admin a) {

			try {
				Admin admin = hTemplate.get(Admin.class, a.getAdminid());
				
				if(admin!=null)
				{
					if(a.getPassword().equals(admin.getPassword())==true)
						return admin;
					else
						return null;
				}
				else
					return null;
			} 
			catch (Exception e) {
				e.printStackTrace();
				return null;
			}
		}
}
