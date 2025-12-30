package com.ips.service;

import java.io.InputStream;
import java.net.HttpURLConnection;
import java.net.URL;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;
import org.springframework.stereotype.Service;
import com.fasterxml.jackson.databind.ObjectMapper;
import com.ips.pojo.NearByAlert;

@Service
public class AlertService {
    private static final double EARTH_RADIUS_KM = 6371;
    // NASA EONET v3 - Sabse stable API 
    private static final String NASA_URL = "https://eonet.gsfc.nasa.gov/api/v3/events?status=open&limit=50";
    private ObjectMapper objectMapper = new ObjectMapper();

    public List<NearByAlert> getNearbyAlerts(double userLat, double userLon, double radiusKm) {
        List<NearByAlert> alerts = new ArrayList<>();
        try {
            URL url = new URL(NASA_URL);
            HttpURLConnection conn = (HttpURLConnection) url.openConnection();
            conn.setRequestMethod("GET");
            conn.setRequestProperty("User-Agent", "Mozilla/5.0"); // Connection stability ke liye

            try (InputStream is = conn.getInputStream()) {
                Map<String, Object> json = objectMapper.readValue(is, Map.class);
                List<Map<String, Object>> events = (List<Map<String, Object>>) json.get("events");

                if (events != null) {
                    for (Map<String, Object> event : events) {
                        // 1. Coordinates nikalna (NASA geometry list bhejta hai)
                        List<Map<String, Object>> geometries = (List<Map<String, Object>>) event.get("geometry");
                        if (geometries == null || geometries.isEmpty()) continue;

                        Map<String, Object> lastGeo = geometries.get(0);
                        List<Object> coords = (List<Object>) lastGeo.get("coordinates");
                        
                        double lon = Double.parseDouble(coords.get(0).toString());
                        double lat = Double.parseDouble(coords.get(1).toString());

                        double distance = calculateDistance(userLat, userLon, lat, lon);

                        // 2. Radius Filter (Testing ke liye radius 10000+ rakhein)
                        if (distance <= radiusKm) {
                            NearByAlert alert = new NearByAlert();
                            
                            // Category extraction
                            List<Map<String, Object>> categories = (List<Map<String, Object>>) event.get("categories");
                            String cat = (categories != null && !categories.isEmpty()) ? 
                                         (String) categories.get(0).get("title") : "Disaster";

                            alert.setType(cat);
                            alert.setDescription((String) event.get("title"));
                            alert.setSeverity("ACTIVE");
                            alert.setDistance(Math.round(distance * 10.0) / 10.0);
                            alert.setLat(lat);
                            alert.setLon(lon);
                            
                            alerts.add(alert);
                        }
                    }
                }
            }
        } catch (Exception e) {
            System.err.println("NASA API Error: " + e.getMessage());
            e.printStackTrace();
        }
        return alerts;
    }

    private double calculateDistance(double lat1, double lon1, double lat2, double lon2) {
        double dLat = Math.toRadians(lat2 - lat1);
        double dLon = Math.toRadians(lon2 - lon1);
        double a = Math.sin(dLat / 2) * Math.sin(dLat / 2) +
                   Math.cos(Math.toRadians(lat1)) * Math.cos(Math.toRadians(lat2)) *
                   Math.sin(dLon / 2) * Math.sin(dLon / 2);
        return 2 * EARTH_RADIUS_KM * Math.atan2(Math.sqrt(a), Math.sqrt(1 - a));
    }
}