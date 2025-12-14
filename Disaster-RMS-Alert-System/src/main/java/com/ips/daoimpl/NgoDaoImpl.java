package com.ips.daoimpl;

import java.util.List;

import javax.transaction.Transactional;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.orm.hibernate5.HibernateTemplate;
import org.springframework.stereotype.Component;

import com.ips.dao.NgoDao;
import com.ips.pojo.Ngo;

@Component
public class NgoDaoImpl implements NgoDao{

	private HibernateTemplate hTemplate;

	@Autowired
	public void sethTemplate(HibernateTemplate hTemplate) {
		this.hTemplate = hTemplate;
	}
	
	@Override
	public boolean addNewNgo(Ngo n) {
		try {
	           List<Ngo> list = hTemplate.execute(session -> 
	               session.createQuery("FROM Ngo WHERE email = :email", Ngo.class)
	                      .setParameter("email", n.getEmail())
	                      .getResultList()
	           );

	           if (!list.isEmpty()) {
	               return false; // duplicate email found
	           }

	           hTemplate.save(n);
	           return true;

	       } catch (Exception e) {
	           e.printStackTrace();
	           return false;
	       }
	}

	@Override
	@Transactional
	public Ngo checkNgoCredentials(Ngo n) {
		try {
	           List<Ngo> list = hTemplate.execute(session ->
	                   session.createQuery("FROM Ngo WHERE email = :email", Ngo.class)
	                           .setParameter("email", n.getEmail())
	                           .getResultList()
	           );

	           if (!list.isEmpty()) {
	               Ngo ngo = list.get(0);

	               // Check password
	               if (ngo.getPassword().equals(n.getPassword())) {
	                   return ngo;
	               }
	           }

	           return null;

	       } catch (Exception e) { 
	           e.printStackTrace();
	           return null;
	       }
		}
	
}
