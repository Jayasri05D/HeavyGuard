package com.heavyguard.heavyguard.report;

import com.heavyguard.heavyguard.dto.IndexResponse;
import com.heavyguard.heavyguard.dto.WaterSampleRequest;
import org.apache.poi.ss.usermodel.*;
import org.apache.poi.xssf.usermodel.XSSFWorkbook;

import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.time.LocalDateTime;

public class ExcelExporter {

    public static byte[] exportReport(WaterSampleRequest request,
                                      IndexResponse response) throws IOException {

        Workbook workbook = new XSSFWorkbook();

        Sheet sheet = workbook.createSheet("HeavyGuard Report");

        // -----------------------------
        // Title Style
        // -----------------------------
        Font titleFont = workbook.createFont();
        titleFont.setBold(true);
        titleFont.setFontHeightInPoints((short)18);

        CellStyle titleStyle = workbook.createCellStyle();
        titleStyle.setFont(titleFont);

        // -----------------------------
        // Header Style
        // -----------------------------
        Font headerFont = workbook.createFont();
        headerFont.setBold(true);

        CellStyle headerStyle = workbook.createCellStyle();
        headerStyle.setFont(headerFont);

        int rowIndex = 0;

        // Title
        Row titleRow = sheet.createRow(rowIndex++);
        Cell titleCell = titleRow.createCell(0);
        titleCell.setCellValue("HeavyGuard Water Quality Report");
        titleCell.setCellStyle(titleStyle);

        rowIndex++;

        // Date
        Row dateRow = sheet.createRow(rowIndex++);
        dateRow.createCell(0).setCellValue("Generated On");
        dateRow.createCell(1).setCellValue(LocalDateTime.now().toString());

        rowIndex++;

        // =============================
        // Heavy Metal Values
        // =============================
        Row header = sheet.createRow(rowIndex++);
        header.createCell(0).setCellValue("Parameter");
        header.createCell(1).setCellValue("Value (mg/L)");

        header.getCell(0).setCellStyle(headerStyle);
        header.getCell(1).setCellStyle(headerStyle);

        addParameter(sheet, rowIndex++, "Lead", request.getLead());
        addParameter(sheet, rowIndex++, "Cadmium", request.getCadmium());
        addParameter(sheet, rowIndex++, "Arsenic", request.getArsenic());
        addParameter(sheet, rowIndex++, "Mercury", request.getMercury());
        addParameter(sheet, rowIndex++, "Chromium", request.getChromium());
        addParameter(sheet, rowIndex++, "Nickel", request.getNickel());

        rowIndex++;

        // =============================
        // Index Results
        // =============================

        Row resultHeader = sheet.createRow(rowIndex++);
        resultHeader.createCell(0).setCellValue("Calculated Index");
        resultHeader.createCell(1).setCellValue("Value");

        resultHeader.getCell(0).setCellStyle(headerStyle);
        resultHeader.getCell(1).setCellStyle(headerStyle);

        addParameter(sheet, rowIndex++, "HPI", response.getHpi());
        addParameter(sheet, rowIndex++, "HMPI", response.getHmpi());
        addParameter(sheet, rowIndex++, "HEI", response.getHei());
        addParameter(sheet, rowIndex++, "WQI", response.getWqi());

        addText(sheet, rowIndex++, "Water Quality",
                response.getWaterQuality());

        addText(sheet, rowIndex++, "Risk Level",
                response.getRiskLevel());

        // Auto Size
        sheet.autoSizeColumn(0);
        sheet.autoSizeColumn(1);

        ByteArrayOutputStream outputStream = new ByteArrayOutputStream();

        workbook.write(outputStream);
        workbook.close();

        return outputStream.toByteArray();
    }

    private static void addParameter(Sheet sheet,
                                     int rowNumber,
                                     String name,
                                     Double value) {

        Row row = sheet.createRow(rowNumber);
        row.createCell(0).setCellValue(name);

        if (value != null) {
            row.createCell(1).setCellValue(value);
        } else {
            row.createCell(1).setCellValue("N/A");
        }
    }

    private static void addText(Sheet sheet,
                                int rowNumber,
                                String key,
                                String value) {

        Row row = sheet.createRow(rowNumber);
        row.createCell(0).setCellValue(key);

        if (value != null) {
            row.createCell(1).setCellValue(value);
        } else {
            row.createCell(1).setCellValue("N/A");
        }
    }
}