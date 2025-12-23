package com.ips.daoimpl;

import java.util.List;

import javax.transaction.Transactional;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.orm.hibernate5.HibernateTemplate;
import org.springframework.stereotype.Component;

import com.ips.dao.NgoDao;
import com.ips.pojo.HelpRequest;
import com.ips.pojo.Ngo;
import com.ips.pojo.Resource;
import com.ips.pojo.Volunteer;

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
	
	@Override
	@Transactional
	public List<HelpRequest> getAllPendingRequests() {
	    try {
	        return hTemplate.execute(session ->
	            session.createQuery("FROM HelpRequest WHERE volunteerId = 0", HelpRequest.class)
	                   .getResultList()
	        );
	    } catch (Exception e) {
	        e.printStackTrace();
	        return null;
	    }
	}

	@Override
	@Transactional
	public List<Volunteer> getAllVolunteers() {
	    try {
	        return hTemplate.loadAll(Volunteer.class);
	    } catch (Exception e) {
	        e.printStackTrace();
	        return null;
	    }
	}

	@Override
	@Transactional
	public void assignTask(long requestId, int volunteerId) {
	    try {
	        HelpRequest hr = hTemplate.get(HelpRequest.class, requestId);
	        if (hr != null) {
	            hr.setVolunteerId(volunteerId);
	            hr.setStatus("Assigned by NGO"); // Status update [cite: 131]
	            hTemplate.update(hr);
	        }
	    } catch (Exception e) {
	        e.printStackTrace();
	    }
	}

	@Override
	public List<HelpRequest> getAllAssignedTasks() {
		// TODO Auto-generated method stub
		return null;
	}

	@Override
	public List<Resource> getAllResources() {
		// TODO Auto-generated method stub
		return null;
	}
	
	
	
}
