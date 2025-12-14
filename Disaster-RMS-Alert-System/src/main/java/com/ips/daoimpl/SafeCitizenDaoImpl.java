package com.ips.daoimpl;

import javax.transaction.Transactional;

import org.hibernate.Session;
import org.hibernate.SessionFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Component;

import com.ips.dao.SafeCitizenDao;
import com.ips.pojo.SafeCitizen;

@Component
@Transactional
public class SafeCitizenDaoImpl implements SafeCitizenDao {
	
	@Autowired
    private SessionFactory sessionFactory;

	@Override
	public boolean saveSafeCitizen(SafeCitizen safe) {
		boolean isSaved = false;
        try {
            Session session = sessionFactory.getCurrentSession();
            session.save(safe);
            isSaved = true;
        }
        catch (Exception e) {
            System.err.println("Error saving SafeCitizen: " + e.getMessage());
            isSaved = false;
        }
        return isSaved;
	}
}
