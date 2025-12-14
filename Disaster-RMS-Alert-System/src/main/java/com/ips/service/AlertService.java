package com.ips.service;

import java.util.ArrayList;
import java.util.List;

import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import com.ips.dao.NearByAlertDao;
import com.ips.pojo.NearByAlert;

import org.springframework.beans.factory.annotation.Autowired;

@Service
@Transactional
public class AlertService {

    @Autowired
    private NearByAlertDao alertDao;

    public List<NearByAlert> getNearbyAlerts(double userLat, double userLon, double radiusKm) {

        List<NearByAlert> all = alertDao.getAllAlerts();  // FIXED
        List<NearByAlert> nearby = new ArrayList<>();     // FIXED

        for (NearByAlert a : all) {     
            double dist = distance(userLat, userLon, a.getLat(), a.getLon());

            if (dist <= radiusKm) {
                nearby.add(a);
            }
        }

        return nearby;
    }

    // Haversine formula
    private double distance(double lat1, double lon1, double lat2, double lon2) {
        double R = 6371;
        double dLat = Math.toRadians(lat2 - lat1);
        double dLon = Math.toRadians(lon2 - lon1);

        double a = Math.sin(dLat/2) * Math.sin(dLat/2)
                 + Math.cos(Math.toRadians(lat1)) * Math.cos(Math.toRadians(lat2))
                 * Math.sin(dLon/2) * Math.sin(dLon/2);

        double c = 2 * Math.atan2(Math.sqrt(a), Math.sqrt(1-a));

        return R * c;
    }
}
