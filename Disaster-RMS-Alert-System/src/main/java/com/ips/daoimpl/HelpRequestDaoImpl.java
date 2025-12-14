package com.ips.daoimpl;

//import java.util.List;

import javax.transaction.Transactional;
import org.hibernate.Session;
import org.hibernate.SessionFactory;
//import org.hibernate.query.Query;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Component;
import com.ips.dao.HelpRequestDao;
import com.ips.pojo.HelpRequest;

@Component
@Transactional
public class HelpRequestDaoImpl implements HelpRequestDao {
	
    @Autowired
    private SessionFactory sessionFactory;
    
    @Override
    public boolean saveHelpRequest(HelpRequest request) {
        boolean isSaved = false;
        try {
            Session session = sessionFactory.getCurrentSession();
            session.save(request);
            isSaved = true;
        }
        catch (Exception e) {
            System.err.println("Error saving HelpRequest: " + e.getMessage());
            isSaved = false;
        }
        return isSaved;
    }
 /*
    @Override
    public List<HelpRequest> getRequestsByVolunteer(int volunteerId) {
        Session session = sessionFactory.getCurrentSession();
        Query<HelpRequest> query = session.createQuery(
            "FROM HelpRequest WHERE volunteerId = :volId", HelpRequest.class);
        query.setParameter("volId", volunteerId);

        return query.getResultList();
    }

    @Override
    public boolean updateStatus(String requestId, String status) {
        Session session = sessionFactory.getCurrentSession();
        HelpRequest req = session.get(HelpRequest.class, requestId);

        if (req != null) {
            req.setStatus(status);
            session.update(req);
            return true;
        }
        return false;
    }

    @Override
    public boolean assignVolunteer(String requestId, int volunteerId) {
        Session session = sessionFactory.getCurrentSession();
        HelpRequest req = session.get(HelpRequest.class, requestId);

        if (req != null) {
            req.setVolunteerId(volunteerId);
            req.setStatus("Assigned");
            session.update(req);
            return true;
        }
        return false;
    }
*/
}
