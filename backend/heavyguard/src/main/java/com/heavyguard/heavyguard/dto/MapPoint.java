package com.heavyguard.heavyguard.dto;

public class MapPoint {

    private double latitude;
    private double longitude;

    private String locationName;

    private double hpi;
    private double hmpi;
    private double hei;
    private double wqi;

    private String riskLevel;

    public MapPoint() {
    }

    public MapPoint(double latitude,
                    double longitude,
                    String locationName,
                    double hpi,
                    double hmpi,
                    double hei,
                    double wqi,
                    String riskLevel) {

        this.latitude = latitude;
        this.longitude = longitude;
        this.locationName = locationName;
        this.hpi = hpi;
        this.hmpi = hmpi;
        this.hei = hei;
        this.wqi = wqi;
        this.riskLevel = riskLevel;
    }

    public double getLatitude() {
        return latitude;
    }

    public void setLatitude(double latitude) {
        this.latitude = latitude;
    }

    public double getLongitude() {
        return longitude;
    }

    public void setLongitude(double longitude) {
        this.longitude = longitude;
    }

    public String getLocationName() {
        return locationName;
    }

    public void setLocationName(String locationName) {
        this.locationName = locationName;
    }

    public double getHpi() {
        return hpi;
    }

    public void setHpi(double hpi) {
        this.hpi = hpi;
    }

    public double getHmpi() {
        return hmpi;
    }

    public void setHmpi(double hmpi) {
        this.hmpi = hmpi;
    }

    public double getHei() {
        return hei;
    }

    public void setHei(double hei) {
        this.hei = hei;
    }

    public double getWqi() {
        return wqi;
    }

    public void setWqi(double wqi) {
        this.wqi = wqi;
    }

    public String getRiskLevel() {
        return riskLevel;
    }

    public void setRiskLevel(String riskLevel) {
        this.riskLevel = riskLevel;
    }
}