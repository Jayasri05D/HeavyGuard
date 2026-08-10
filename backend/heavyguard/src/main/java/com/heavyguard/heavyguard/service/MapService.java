package com.heavyguard.heavyguard.service;

import com.heavyguard.heavyguard.dto.MapPoint;
import org.springframework.stereotype.Service;

import java.util.ArrayList;
import java.util.List;
import java.util.stream.Collectors;

@Service
public class MapService {

    private final List<MapPoint> mapPoints = new ArrayList<>();

    /**
     * Save a new water sample location.
     */
    public void addLocation(MapPoint point) {
        mapPoints.add(point);
    }

    /**
     * Return all locations.
     */
    public List<MapPoint> getAllLocations() {
        return mapPoints;
    }

    /**
     * Filter by risk level.
     */
    public List<MapPoint> getLocationsByRisk(String riskLevel) {

        return mapPoints.stream()
                .filter(point ->
                        point.getRiskLevel().equalsIgnoreCase(riskLevel))
                .collect(Collectors.toList());
    }

    /**
     * Remove all locations.
     */
    public void clearAllLocations() {
        mapPoints.clear();
    }
}