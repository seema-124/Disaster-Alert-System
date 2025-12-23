package com.ips.daoimpl;

import java.util.List;

import org.hibernate.Session;
import org.hibernate.SessionFactory;
import org.hibernate.query.Query;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Repository;

import com.ips.dao.NearByAlertDao;
import com.ips.pojo.NearByAlert;

@Repository
public class NearByAlertDaoImpl implements NearByAlertDao {

    @Autowired
    private SessionFactory sessionFactory;

    @Override
    public void saveAlert(NearByAlert alert) {
        sessionFactory.getCurrentSession().save(alert);
    }

    @Override
    public List<NearByAlert> getAllAlerts() {
        Session session = sessionFactory.getCurrentSession();
        Query<NearByAlert> query = session.createQuery("from NearByAlert", NearByAlert.class);
        return query.getResultList();
    }
}
