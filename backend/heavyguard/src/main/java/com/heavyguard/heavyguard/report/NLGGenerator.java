package com.heavyguard.heavyguard.report;

import com.heavyguard.heavyguard.dto.IndexResponse;
import com.heavyguard.heavyguard.dto.WaterSampleRequest;

public class NLGGenerator {

    public static String generateReport(WaterSampleRequest request,
                                        IndexResponse response) {

        StringBuilder report = new StringBuilder();

        report.append("HeavyGuard Water Quality Analysis Report\n\n");

        report.append("Heavy Metal Concentrations:\n");
        report.append(String.format("Lead: %.4f mg/L\n", request.getLead()));
        report.append(String.format("Cadmium: %.4f mg/L\n", request.getCadmium()));
        report.append(String.format("Arsenic: %.4f mg/L\n", request.getArsenic()));
        report.append(String.format("Mercury: %.4f mg/L\n", request.getMercury()));
        report.append(String.format("Chromium: %.4f mg/L\n", request.getChromium()));
        report.append(String.format("Nickel: %.4f mg/L\n\n", request.getNickel()));

        report.append("Calculated Indices:\n");
        report.append(String.format("HPI : %.2f\n", response.getHpi()));
        report.append(String.format("HMPI: %.2f\n", response.getHmpi()));
        report.append(String.format("HEI : %.2f\n", response.getHei()));
        report.append(String.format("WQI : %.2f\n\n", response.getWqi()));

        report.append(generateInterpretation(response));

        return report.toString();
    }

    private static String generateInterpretation(IndexResponse response) {

        StringBuilder text = new StringBuilder();

        text.append("Interpretation:\n");

        if (response.getWaterQuality() != null) {
            text.append("The overall water quality is classified as ")
                .append(response.getWaterQuality())
                .append(". ");
        }

        if (response.getRiskLevel() != null) {
            text.append("The associated health risk is ")
                .append(response.getRiskLevel())
                .append(". ");
        }

        // HPI
        if (response.getHpi() < 100) {
            text.append("The Heavy Metal Pollution Index (HPI) is within acceptable limits. ");
        } else {
            text.append("The Heavy Metal Pollution Index (HPI) exceeds the recommended limit, indicating heavy metal pollution. ");
        }

        // HEI
        if (response.getHei() < 10) {
            text.append("The Heavy Metal Evaluation Index (HEI) indicates low contamination. ");
        } else if (response.getHei() < 20) {
            text.append("The Heavy Metal Evaluation Index (HEI) indicates moderate contamination. ");
        } else {
            text.append("The Heavy Metal Evaluation Index (HEI) indicates severe contamination. ");
        }

        // HMPI
        if (response.getHmpi() < 25) {
            text.append("The Heavy Metal Pollution Index (HMPI) suggests low pollution. ");
        } else if (response.getHmpi() < 50) {
            text.append("The HMPI suggests moderate pollution. ");
        } else {
            text.append("The HMPI suggests high pollution. ");
        }

        // WQI
        if (response.getWqi() <= 50) {
            text.append("The Water Quality Index indicates excellent water quality.");
        } else if (response.getWqi() <= 100) {
            text.append("The Water Quality Index indicates good water quality.");
        } else if (response.getWqi() <= 200) {
            text.append("The Water Quality Index indicates poor water quality.");
        } else if (response.getWqi() <= 300) {
            text.append("The Water Quality Index indicates very poor water quality.");
        } else {
            text.append("The water is unsuitable for drinking.");
        }

        return text.toString();
    }
}