package com.ips.daoimpl;

import java.util.List;

import javax.transaction.Transactional;

import org.hibernate.SessionFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.orm.hibernate5.HibernateTemplate;
import org.springframework.stereotype.Component;

import com.ips.dao.CitizenDao;
import com.ips.pojo.Citizen;

@Component
public class CitizenDaoImpl implements CitizenDao{

	private HibernateTemplate hTemplate;
	
		@Autowired
		SessionFactory sessionFactory;

	   @Autowired
		public void sethTemplate(HibernateTemplate hTemplate) {
			this.hTemplate = hTemplate;
		}
	   
	   @Transactional
	   public boolean addNewCitizen(Citizen c) {
	       try {
	           List<Citizen> list = hTemplate.execute(session -> 
	               session.createQuery("FROM Citizen WHERE email = :email", Citizen.class)
	                      .setParameter("email", c.getEmail())
	                      .getResultList()
	           );

	           if (!list.isEmpty()) {
	               return false; // duplicate email found
	           }
	           else 
	           {
	        	   hTemplate.save(c);
	        	   return true;
	           }

	       } catch (Exception e) {
	           e.printStackTrace();
	           return false;
	       }
	   }

	   @Override
	   @Transactional
	   public Citizen checkCitizenCredentials(Citizen c) {

	       try {

	           // Fetch citizen by email
	           List<Citizen> list = hTemplate.execute(session ->
	                   session.createQuery("FROM Citizen WHERE email = :email", Citizen.class)
	                           .setParameter("email", c.getEmail())
	                           .getResultList()
	           );

	           // If email exists
	           if (!list.isEmpty()) {
	               Citizen citizen = list.get(0);

	               // Check password
	               if (citizen.getPassword().equals(c.getPassword())) {
	                   return citizen;
	               }
	           }

	           return null;

	       } catch (Exception e) {
	           e.printStackTrace();
	           return null;
	       }
	   }
}
