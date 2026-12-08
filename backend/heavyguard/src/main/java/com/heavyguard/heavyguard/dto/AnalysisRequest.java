package com.heavyguard.heavyguard.dto;

public class AnalysisRequest {

    private double lead;
    private double cadmium;
    private double arsenic;
    private double mercury;
    private double chromium;
    private double nickel;

    public AnalysisRequest() {
    }

    public double getLead() {
        return lead;
    }

    public void setLead(double lead) {
        this.lead = lead;
    }

    public double getCadmium() {
        return cadmium;
    }

    public void setCadmium(double cadmium) {
        this.cadmium = cadmium;
    }

    public double getArsenic() {
        return arsenic;
    }

    public void setArsenic(double arsenic) {
        this.arsenic = arsenic;
    }

    public double getMercury() {
        return mercury;
    }

    public void setMercury(double mercury) {
        this.mercury = mercury;
    }

    public double getChromium() {
        return chromium;
    }

    public void setChromium(double chromium) {
        this.chromium = chromium;
    }

    public double getNickel() {
        return nickel;
    }

    public void setNickel(double nickel) {
        this.nickel = nickel;
    }
}