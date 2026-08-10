package com.heavyguard.heavyguard.service;

import com.heavyguard.heavyguard.dto.IndexResponse;
import com.heavyguard.heavyguard.dto.WaterSampleRequest;
import com.heavyguard.heavyguard.indices.IndexCalculator;
import com.heavyguard.heavyguard.report.PDFGenerator;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

@Service
public class PDFService {

    @Autowired
    private IndexCalculator indexCalculator;

    /**
     * Generates a PDF report for a water sample.
     *
     * @param request Water sample input
     * @return PDF as byte array
     */
    public byte[] generatePDF(WaterSampleRequest request) {

        try {

            // Calculate all water quality indices
            IndexResponse response = indexCalculator.calculate(request);

            // Generate PDF
            return PDFGenerator.generateReport(request, response);

        } catch (Exception e) {

            throw new RuntimeException("Failed to generate PDF report.", e);

        }
    }
}