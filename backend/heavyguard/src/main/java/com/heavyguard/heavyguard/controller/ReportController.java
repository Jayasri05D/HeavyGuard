package com.heavyguard.heavyguard.controller;

import com.heavyguard.heavyguard.dto.WaterSampleRequest;
import com.heavyguard.heavyguard.service.ReportService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ContentDisposition;
import org.springframework.http.HttpHeaders;
import org.springframework.http.MediaType;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

@RestController
@RequestMapping("/api/reports")
@CrossOrigin(origins = "*")
public class ReportController {

    @Autowired
    private ReportService reportService;

    /**
     * Generate PDF Report
     */
    @PostMapping("/pdf")
    public ResponseEntity<byte[]> generatePDF(
            @RequestBody WaterSampleRequest request) {

        byte[] pdf = reportService.generatePDFReport(request);

        HttpHeaders headers = new HttpHeaders();
        headers.setContentType(MediaType.APPLICATION_PDF);
        headers.setContentDisposition(
                ContentDisposition.attachment()
                        .filename("HeavyGuard_Report.pdf")
                        .build());

        return ResponseEntity.ok()
                .headers(headers)
                .body(pdf);
    }

    /**
     * Generate Excel Report
     */
    @PostMapping("/excel")
    public ResponseEntity<byte[]> generateExcel(
            @RequestBody WaterSampleRequest request) {

        byte[] excel = reportService.generateExcelReport(request);

        HttpHeaders headers = new HttpHeaders();
        headers.setContentType(
                MediaType.parseMediaType(
                        "application/vnd.openxmlformats-officedocument.spreadsheetml.sheet"));

        headers.setContentDisposition(
                ContentDisposition.attachment()
                        .filename("HeavyGuard_Report.xlsx")
                        .build());

        return ResponseEntity.ok()
                .headers(headers)
                .body(excel);
    }

    /**
     * Generate Text Summary
     */
    @PostMapping("/summary")
    public ResponseEntity<String> generateSummary(
            @RequestBody WaterSampleRequest request) {

        return ResponseEntity.ok(
                reportService.generateSummary(request));
    }
}