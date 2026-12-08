// package com.heavyguard.heavyguard.dto;

// public class IndexResponse {

//     private double hpi;
//     private double hmpi;
//     private double hei;
//     private double wqi;

//     private String waterQuality;
//     private String riskLevel;
//     public double getHpi() {
//         return hpi;
//     }
//     public void setHpi(double hpi) {
//         this.hpi = hpi;
//     }
//     public double getHmpi() {
//         return hmpi;
//     }
//     public void setHmpi(double hmpi) {
//         this.hmpi = hmpi;
//     }
//     public double getHei() {
//         return hei;
//     }
//     public void setHei(double hei) {
//         this.hei = hei;
//     }
//     public double getWqi() {
//         return wqi;
//     }
//     public void setWqi(double wqi) {
//         this.wqi = wqi;
//     }
//     public String getWaterQuality() {
//         return waterQuality;
//     }
//     public void setWaterQuality(String waterQuality) {
//         this.waterQuality = waterQuality;
//     }
//     public String getRiskLevel() {
//         return riskLevel;
//     }
//     public void setRiskLevel(String riskLevel) {
//         this.riskLevel = riskLevel;
//     }

//     // getters setters
    
// }

package com.heavyguard.heavyguard.dto;

import java.util.List;

public class IndexResponse {

    private double hpi;
    private double hmpi;
    private double hei;
    private double wqi;

    private String waterQuality;
    private String riskLevel;

    private String selectedStandard;

    private List<MetalResult> metalResults;

    private List<String> recommendations;

    // ==========================================================
    // HPI
    // ==========================================================

    public double getHpi() {
        return hpi;
    }

    public void setHpi(double hpi) {
        this.hpi = hpi;
    }

    // ==========================================================
    // HMPI
    // ==========================================================

    public double getHmpi() {
        return hmpi;
    }

    public void setHmpi(double hmpi) {
        this.hmpi = hmpi;
    }

    // ==========================================================
    // HEI
    // ==========================================================

    public double getHei() {
        return hei;
    }

    public void setHei(double hei) {
        this.hei = hei;
    }

    // ==========================================================
    // WQI
    // ==========================================================

    public double getWqi() {
        return wqi;
    }

    public void setWqi(double wqi) {
        this.wqi = wqi;
    }

    // ==========================================================
    // WATER QUALITY
    // ==========================================================

    public String getWaterQuality() {
        return waterQuality;
    }

    public void setWaterQuality(String waterQuality) {
        this.waterQuality = waterQuality;
    }

    // ==========================================================
    // RISK LEVEL
    // ==========================================================

    public String getRiskLevel() {
        return riskLevel;
    }

    public void setRiskLevel(String riskLevel) {
        this.riskLevel = riskLevel;
    }

    // ==========================================================
    // STANDARD
    // ==========================================================

    public String getSelectedStandard() {
        return selectedStandard;
    }

    public void setSelectedStandard(String selectedStandard) {
        this.selectedStandard = selectedStandard;
    }

    // ==========================================================
    // METAL RESULTS
    // ==========================================================

    public List<MetalResult> getMetalResults() {
        return metalResults;
    }

    public void setMetalResults(
            List<MetalResult> metalResults) {

        this.metalResults = metalResults;
    }

    // ==========================================================
    // RECOMMENDATIONS
    // ==========================================================

    public List<String> getRecommendations() {
        return recommendations;
    }

    public void setRecommendations(
            List<String> recommendations) {

        this.recommendations = recommendations;
    }
}

