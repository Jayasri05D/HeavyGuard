package com.heavyguard.heavyguard.dto;

public class IndexResponse {

    private double hpi;
    private double hmpi;
    private double hei;
    private double wqi;

    private String waterQuality;
    private String riskLevel;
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
    public String getWaterQuality() {
        return waterQuality;
    }
    public void setWaterQuality(String waterQuality) {
        this.waterQuality = waterQuality;
    }
    public String getRiskLevel() {
        return riskLevel;
    }
    public void setRiskLevel(String riskLevel) {
        this.riskLevel = riskLevel;
    }

    // getters setters
    
}