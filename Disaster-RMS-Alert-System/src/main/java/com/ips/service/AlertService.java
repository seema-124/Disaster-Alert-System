package com.ips.service;

import java.io.InputStream;
import java.net.URL;
import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;
import org.springframework.stereotype.Service;
import com.fasterxml.jackson.databind.ObjectMapper;
import com.ips.pojo.NearByAlert;

@Service
public class AlertService {

    private static final double EARTH_RADIUS_KM = 6371;
    // NASA EONET API - Single source for multiple disasters
    private static final String NASA_EONET_URL = "https://eonet.gsfc.nasa.gov/api/v3/events";
    private ObjectMapper objectMapper = new ObjectMapper();

    public List<NearByAlert> getNearbyAlerts(double userLat, double userLon, double radiusKm) {
        List<NearByAlert> alerts = new ArrayList<>();

        try (InputStream is = new URL(NASA_EONET_URL).openStream()) {
            Map<String, Object> json = objectMapper.readValue(is, Map.class);
            List<Map<String, Object>> events = (List<Map<String, Object>>) json.get("events");

            if (events != null) {
                for (Map<String, Object> event : events) {
                    // Category extract karein (e.g., Wildfires, Severe Storms)
                    List<Map<String, Object>> categories = (List<Map<String, Object>>) event.get("categories");
                    String category = (categories != null && !categories.isEmpty()) ? 
                                     (String) categories.get(0).get("title") : "Disaster";

                    // Location extract karein
                    List<Map<String, Object>> geometries = (List<Map<String, Object>>) event.get("geometry");
                    if (geometries == null || geometries.isEmpty()) continue;

                    Map<String, Object> lastGeo = geometries.get(geometries.size() - 1);
                    List<Double> coords = (List<Double>) lastGeo.get("coordinates");

                    double lon = coords.get(0);
                    double lat = coords.get(1);

                    double distance = calculateDistance(userLat, userLon, lat, lon);

                    // Agar event radius ke andar hai
                    if (distance <= radiusKm) {
                        NearByAlert alert = new NearByAlert();
                        alert.setType(category);
                        alert.setSeverity("Active");
                        alert.setDescription((String) event.get("title"));
                        alert.setLat(lat);
                        alert.setLon(lon);
                        alert.setDistance(distance);
                        alert.setCreatedAt((String) lastGeo.get("date"));
                        alerts.add(alert);
                    }
                }
            }
        } catch (Exception e) {
            System.err.println("NASA API Fetch Error: " + e.getMessage());
        }
        return alerts;
    }

    private double calculateDistance(double lat1, double lon1, double lat2, double lon2) {
        double dLat = Math.toRadians(lat2 - lat1);
        double dLon = Math.toRadians(lon2 - lon1);
        double a = Math.sin(dLat / 2) * Math.sin(dLat / 2)
                + Math.cos(Math.toRadians(lat1)) * Math.cos(Math.toRadians(lat2))
                * Math.sin(dLon / 2) * Math.sin(dLon / 2);
        return 2 * EARTH_RADIUS_KM * Math.atan2(Math.sqrt(a), Math.sqrt(1 - a));
    }
}