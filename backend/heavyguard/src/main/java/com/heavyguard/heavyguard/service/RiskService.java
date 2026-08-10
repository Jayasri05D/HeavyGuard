package com.heavyguard.heavyguard.service;

import com.heavyguard.heavyguard.dto.IndexResponse;
import org.springframework.stereotype.Service;

@Service
public class RiskService {

    /**
     * Determines the overall risk level based on the calculated indices.
     */
    public String calculateRiskLevel(IndexResponse response) {

        if (response == null) {
            return "Unknown";
        }

        double hpi = response.getHpi();
        double hmpi = response.getHmpi();
        double hei = response.getHei();
        double wqi = response.getWqi();

        // High Risk
        if (hpi > 100 || hmpi > 50 || hei > 20 || wqi > 300) {
            return "High";
        }

        // Moderate Risk
        if (hpi > 75 || hmpi > 25 || hei > 10 || wqi > 200) {
            return "Moderate";
        }

        // Low Risk
        return "Low";
    }

    /**
     * Determines water quality based on WQI.
     */
    public String determineWaterQuality(double wqi) {

        if (wqi <= 50) {
            return "Excellent";
        } else if (wqi <= 100) {
            return "Good";
        } else if (wqi <= 200) {
            return "Poor";
        } else if (wqi <= 300) {
            return "Very Poor";
        } else {
            return "Unsuitable for Drinking";
        }
    }

    /**
     * Updates the response object with risk level and water quality.
     */
    public void updateRiskAssessment(IndexResponse response) {

        response.setRiskLevel(calculateRiskLevel(response));
        response.setWaterQuality(
                determineWaterQuality(response.getWqi())
        );
    }
}