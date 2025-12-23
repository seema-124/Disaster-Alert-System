package com.ips.daoimpl;

import java.util.List;

import javax.transaction.Transactional;
import org.hibernate.query.Query;
import org.hibernate.Session;
import org.hibernate.SessionFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.orm.hibernate5.HibernateTemplate;
import org.springframework.stereotype.Component;

import com.ips.dao.VolunteerDao;
import com.ips.pojo.HelpRequest;
import com.ips.pojo.Volunteer;

@Component
public class VolunteerDaoImpl implements VolunteerDao {

	private HibernateTemplate hTemplate;
	
	@Autowired
	SessionFactory sessionFactory;

   @Autowired
	public void sethTemplate(HibernateTemplate hTemplate) {
		this.hTemplate = hTemplate;
	}
   
    @Override
    @Transactional
    public boolean addNewVolunteer(Volunteer v) {
        try {
            // Check if volunteerId already exists
            List<Volunteer> list = hTemplate.execute(session ->
                session.createQuery("FROM Volunteer WHERE volunteerId = :volunteerId", Volunteer.class)
                        .setParameter("volunteerId", v.getVolunteerId())
                        .getResultList()
            );

            if (!list.isEmpty()) {
                // volunteerId already exists
                return false;
            }

            // Save new volunteer
            hTemplate.save(v);
            return true;

        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

    @Override
    @Transactional
    public Volunteer checkVolunteerCredentials(Volunteer v) {
        try {
            Volunteer volunteer = hTemplate.get(Volunteer.class, v.getVolunteerId());

            if (volunteer != null && volunteer.getPassword().equals(v.getPassword())) {
                return volunteer;
            }

            return null;

        } catch (Exception e) {
            e.printStackTrace();
            return null;
        }
    }

    @Transactional
    public void updateTaskStatus(int taskId, String status) {
        Session session = sessionFactory.getCurrentSession();
        HelpRequest hr = session.get(HelpRequest.class, taskId);
        if(hr != null) {
            hr.setStatus(status);
            session.update(hr);
        }
    }
    
 // Method to fetch tasks assigned to a specific volunteer
    public List<HelpRequest> getTasksForVolunteer(int volunteerId) {
        Session session = sessionFactory.openSession();
        // Fetching only those requests where volunteerId matches
        Query<HelpRequest> query = session.createQuery("from HelpRequest where volunteerId = :vid", HelpRequest.class);
        query.setParameter("vid", volunteerId);
        List<HelpRequest> list = query.list();
        session.close();
        return list;
    }

    // Method to update status
    @Transactional
    public boolean updateTaskStatus(Long requestId, String status) {
        try {
            Session session = sessionFactory.getCurrentSession();
            HelpRequest hr = session.get(HelpRequest.class, requestId);
            if (hr != null) {
                hr.setStatus(status);
                session.update(hr);
                return true;
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return false;
    }
}
