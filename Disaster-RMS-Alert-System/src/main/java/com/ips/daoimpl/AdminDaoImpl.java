package com.ips.daoimpl;

import java.util.List;

import javax.transaction.Transactional;

import org.hibernate.SessionFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.orm.hibernate5.HibernateTemplate;
import org.springframework.stereotype.Component;

import com.ips.dao.AdminDao;
import com.ips.pojo.Admin;
import com.ips.pojo.HelpRequest;
import com.ips.pojo.Ngo;
import com.ips.pojo.Volunteer;

@Component
public class AdminDaoImpl implements AdminDao{

	private HibernateTemplate hTemplate;
	
	@Autowired
    private SessionFactory sessionFactory;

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
	   
	   @Transactional
	   public void approveNgo(int ngoId) {
	       Ngo ngo = sessionFactory.getCurrentSession().get(Ngo.class, ngoId);
	       if (ngo != null) {
	           ngo.setStatus("APPROVED");
	           sessionFactory.getCurrentSession().update(ngo);
	       }
	   }
	
		@Transactional
		public List<Volunteer> getAllVolunteers() {
		    return sessionFactory.getCurrentSession().createQuery("from Volunteer", Volunteer.class).list();
		}
	
		@Transactional
		public void assignVolunteer(Long requestId, int volunteerId) {
		    HelpRequest hr = sessionFactory.getCurrentSession().get(HelpRequest.class, requestId);
		    if (hr != null) {
		        hr.setVolunteerId(volunteerId);
		        hr.setStatus("Assigned"); // Update status from pending
		        sessionFactory.getCurrentSession().update(hr);
		    }
		}

	    @Transactional
	    public long getNgoCount() {
	        return (long) sessionFactory.getCurrentSession().createQuery("select count(*) from Ngo").uniqueResult();
	    }

	    @Transactional
	    public long getVolunteerCount() {
	        return (long) sessionFactory.getCurrentSession().createQuery("select count(*) from Volunteer").uniqueResult();
	    }

	    @Transactional
	    public List<HelpRequest> getAllHelpRequests() {
	        return sessionFactory.getCurrentSession().createQuery("from HelpRequest", HelpRequest.class).list();
	    }
	    
	    @Transactional
	    public long getActiveRequestsCount() {
	        return (long) sessionFactory.getCurrentSession().createQuery("select count(*) from HelpRequest where status='Pending'").uniqueResult();
	    }
	    
	    @Transactional
	    public List<Ngo> getAllNgos() {
	        return sessionFactory.getCurrentSession().createQuery("from Ngo", Ngo.class).list();
	    }

	    @Transactional
	    public List<Volunteer> getAllVolunteersList() {
	        return sessionFactory.getCurrentSession().createQuery("from Volunteer", Volunteer.class).list();
	    }

	    @Transactional
	    public void deleteNgo(String ngoId) {
	        Ngo ngo = sessionFactory.getCurrentSession().get(Ngo.class, ngoId);
	        if(ngo != null) sessionFactory.getCurrentSession().delete(ngo);
	    }
}
