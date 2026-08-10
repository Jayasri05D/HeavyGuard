package com.heavyguard.heavyguard.service;

import org.springframework.stereotype.Service;

@Service
public class AnalysisService {

    public String getWaterQuality(double wqi) {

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

    public String getRiskLevel(double wqi) {

        if (wqi <= 50) {
            return "Low";
        } else if (wqi <= 100) {
            return "Moderate";
        } else if (wqi <= 200) {
            return "High";
        } else if (wqi <= 300) {
            return "Very High";
        } else {
            return "Critical";
        }
    }
}