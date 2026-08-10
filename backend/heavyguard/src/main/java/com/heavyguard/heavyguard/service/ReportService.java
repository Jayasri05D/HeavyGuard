package com.heavyguard.heavyguard.service;

import com.heavyguard.heavyguard.dto.IndexResponse;
import com.heavyguard.heavyguard.dto.WaterSampleRequest;
import com.heavyguard.heavyguard.indices.IndexCalculator;
import com.heavyguard.heavyguard.report.ExcelExporter;
import com.heavyguard.heavyguard.report.NLGGenerator;
import com.heavyguard.heavyguard.report.PDFGenerator;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.io.IOException;

@Service
public class ReportService {

    @Autowired
    private IndexCalculator indexCalculator;

    /**
     * Generate PDF report.
     */
    public byte[] generatePDFReport(WaterSampleRequest request) {

        try {

            IndexResponse response = indexCalculator.calculate(request);

            return PDFGenerator.generateReport(request, response);

        } catch (Exception e) {

            throw new RuntimeException("Failed to generate PDF report.", e);

        }
    }

    /**
     * Generate Excel report.
     */
    public byte[] generateExcelReport(WaterSampleRequest request) {

        try {

            IndexResponse response = indexCalculator.calculate(request);

            return ExcelExporter.exportReport(request, response);

        } catch (IOException e) {

            throw new RuntimeException("Failed to generate Excel report.", e);

        }
    }

    /**
     * Generate AI/NLG text summary.
     */
    public String generateSummary(WaterSampleRequest request) {

        IndexResponse response = indexCalculator.calculate(request);

        return NLGGenerator.generateReport(request, response);
    }

}