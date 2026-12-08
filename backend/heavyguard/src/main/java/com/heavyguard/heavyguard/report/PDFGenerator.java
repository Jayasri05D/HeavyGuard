package com.heavyguard.heavyguard.report;

import com.heavyguard.heavyguard.dto.IndexResponse;
import com.heavyguard.heavyguard.dto.MetalResult;
import com.heavyguard.heavyguard.dto.WaterSampleRequest;
import com.itextpdf.text.*;
import com.itextpdf.text.pdf.*;

import java.io.ByteArrayOutputStream;
import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;

public class PDFGenerator {

    public static byte[] generateReport(
            WaterSampleRequest request,
            IndexResponse response) {

        try {

            ByteArrayOutputStream output =
                    new ByteArrayOutputStream();

            Document document =
                    new Document(
                            PageSize.A4,
                            36,
                            36,
                            40,
                            40
                    );

            PdfWriter.getInstance(
                    document,
                    output
            );

            document.open();

            // ==================================================
            // FONTS
            // ==================================================

            Font titleFont =
                    FontFactory.getFont(
                            FontFactory.HELVETICA_BOLD,
                            22
                    );

            Font subtitleFont =
                    FontFactory.getFont(
                            FontFactory.HELVETICA,
                            10,
                            Font.NORMAL,
                            BaseColor.GRAY
                    );

            Font headingFont =
                    FontFactory.getFont(
                            FontFactory.HELVETICA_BOLD,
                            15
                    );

            Font normalFont =
                    FontFactory.getFont(
                            FontFactory.HELVETICA,
                            10
                    );

            Font boldFont =
                    FontFactory.getFont(
                            FontFactory.HELVETICA_BOLD,
                            10
                    );

            Font warningFont =
                    FontFactory.getFont(
                            FontFactory.HELVETICA_BOLD,
                            10,
                            BaseColor.RED
                    );

            Font safeFont =
                    FontFactory.getFont(
                            FontFactory.HELVETICA_BOLD,
                            10,
                            new BaseColor(0, 128, 0)
                    );

            // ==================================================
            // HEADER
            // ==================================================

            Paragraph title =
                    new Paragraph(
                            "HeavyGuard",
                            titleFont
                    );

            title.setAlignment(
                    Element.ALIGN_CENTER
            );

            document.add(title);

            Paragraph reportTitle =
                    new Paragraph(
                            "Water Quality Analysis Report",
                            headingFont
                    );

            reportTitle.setAlignment(
                    Element.ALIGN_CENTER
            );

            document.add(reportTitle);

            document.add(
                    new Paragraph(
                            "Automated Heavy Metal Pollution Assessment",
                            subtitleFont
                    )
            );

            document.add(
                    new Paragraph(" ")
            );

            // ==================================================
            // REPORT INFORMATION
            // ==================================================

            document.add(
                    new Paragraph(
                            "Report Information",
                            headingFont
                    )
            );

            PdfPTable infoTable =
                    new PdfPTable(2);

            infoTable.setWidthPercentage(100);

            infoTable.setWidths(
                    new float[]{35, 65}
            );

            addCell(
                    infoTable,
                    "Generated On",
                    boldFont
            );

            addCell(
                    infoTable,
                    LocalDateTime.now()
                            .format(
                                    DateTimeFormatter.ofPattern(
                                            "dd-MM-yyyy HH:mm:ss"
                                    )
                            ),
                    normalFont
            );

            addCell(
                    infoTable,
                    "Standard",
                    boldFont
            );

            addCell(
                    infoTable,
                    response.getSelectedStandard(),
                    normalFont
            );

            document.add(infoTable);

            document.add(
                    new Paragraph(" ")
            );

            // ==================================================
            // OVERALL ASSESSMENT
            // ==================================================

            document.add(
                    new Paragraph(
                            "Overall Assessment",
                            headingFont
                    )
            );

            PdfPTable assessmentTable =
                    new PdfPTable(2);

            assessmentTable.setWidthPercentage(100);

            addCell(
                    assessmentTable,
                    "Water Quality",
                    boldFont
            );

            addCell(
                    assessmentTable,
                    response.getWaterQuality(),
                    normalFont
            );

            addCell(
                    assessmentTable,
                    "Risk Level",
                    boldFont
            );

            addCell(
                    assessmentTable,
                    response.getRiskLevel(),
                    normalFont
            );

            document.add(
                    assessmentTable
            );

            document.add(
                    new Paragraph(" ")
            );

            // ==================================================
            // POLLUTION INDICES
            // ==================================================

            document.add(
                    new Paragraph(
                            "Pollution Indices",
                            headingFont
                    )
            );

            PdfPTable indexTable =
                    new PdfPTable(2);

            indexTable.setWidthPercentage(100);

            addHeaderCell(
                    indexTable,
                    "Index"
            );

            addHeaderCell(
                    indexTable,
                    "Calculated Value"
            );

            addCell(
                    indexTable,
                    "Heavy Metal Pollution Index (HPI)",
                    normalFont
            );

            addCell(
                    indexTable,
                    format(response.getHpi()),
                    normalFont
            );

            addCell(
                    indexTable,
                    "Heavy Metal Pollution Index (HMPI)",
                    normalFont
            );

            addCell(
                    indexTable,
                    format(response.getHmpi()),
                    normalFont
            );

            addCell(
                    indexTable,
                    "Heavy Metal Evaluation Index (HEI)",
                    normalFont
            );

            addCell(
                    indexTable,
                    format(response.getHei()),
                    normalFont
            );

            addCell(
                    indexTable,
                    "Water Quality Index (WQI)",
                    normalFont
            );

            addCell(
                    indexTable,
                    format(response.getWqi()),
                    normalFont
            );

            document.add(indexTable);

            document.add(
                    new Paragraph(" ")
            );

            // ==================================================
            // HEAVY METAL ANALYSIS
            // ==================================================

            document.add(
                    new Paragraph(
                            "Heavy Metal Analysis",
                            headingFont
                    )
            );

            PdfPTable metalTable =
                    new PdfPTable(5);

            metalTable.setWidthPercentage(100);

            metalTable.setWidths(
                    new float[]{
                            22,
                            18,
                            18,
                            22,
                            20
                    }
            );

            addHeaderCell(
                    metalTable,
                    "Metal"
            );

            addHeaderCell(
                    metalTable,
                    "Measured\n(mg/L)"
            );

            addHeaderCell(
                    metalTable,
                    "Limit\n(mg/L)"
            );

            addHeaderCell(
                    metalTable,
                    "Status"
            );

            addHeaderCell(
                    metalTable,
                    "Exceedance"
            );

            if (response.getMetalResults() != null) {

                for (
                        MetalResult metal :
                        response.getMetalResults()
                ) {

                    addCell(
                            metalTable,
                            metal.getMetal()
                                    + " ("
                                    + metal.getSymbol()
                                    + ")",
                            normalFont
                    );

                    addCell(
                            metalTable,
                            format(
                                    metal.getMeasuredValue()
                            ),
                            normalFont
                    );

                    addCell(
                            metalTable,
                            format(
                                    metal.getPermissibleLimit()
                            ),
                            normalFont
                    );

                    Font statusFont =
                            metal.isExceeded()
                                    ? warningFont
                                    : safeFont;

                    addCell(
                            metalTable,
                            metal.isExceeded()
                                    ? "EXCEEDED"
                                    : "WITHIN LIMIT",
                            statusFont
                    );

                    if (metal.isExceeded()) {

                        addCell(
                                metalTable,
                                String.format(
                                        "%.2f ×",
                                        metal.getExceedanceRatio()
                                ),
                                warningFont
                        );

                    } else {

                        addCell(
                                metalTable,
                                "-",
                                normalFont
                        );
                    }
                }
            }

            document.add(
                    metalTable
            );

            document.add(
                    new Paragraph(" ")
            );

            // ==================================================
            // DETAILED INTERPRETATION
            // ==================================================

            document.add(
                    new Paragraph(
                            "Analysis Summary",
                            headingFont
                    )
            );

            if (
                    response.getMetalResults() != null
                            &&
                    !response.getMetalResults().isEmpty()
            ) {

                for (
                        MetalResult metal :
                        response.getMetalResults()
                ) {

                    if (metal.isExceeded()) {

                        Paragraph paragraph =
                                new Paragraph();

                        paragraph.add(
                                new Chunk(
                                        metal.getMetal()
                                                + " ("
                                                + metal.getSymbol()
                                                + ") ",
                                        warningFont
                                )
                        );

                        paragraph.add(
                                new Chunk(
                                        "exceeds the permissible "
                                                + "limit. Measured value: "
                                                + format(
                                                        metal.getMeasuredValue()
                                                )
                                                + " "
                                                + metal.getUnit()
                                                + ", permissible limit: "
                                                + format(
                                                        metal.getPermissibleLimit()
                                                )
                                                + " "
                                                + metal.getUnit()
                                                + ".",
                                        normalFont
                                )
                        );

                        document.add(
                                paragraph
                        );
                    }
                }
            }

            document.add(
                    new Paragraph(" ")
            );

            // ==================================================
            // RECOMMENDATIONS
            // ==================================================

            document.add(
                    new Paragraph(
                            "Recommended Actions",
                            headingFont
                    )
            );

            if (
                    response.getRecommendations() != null
                            &&
                    !response.getRecommendations().isEmpty()
            ) {

                int count = 1;

                for (
                        String recommendation :
                        response.getRecommendations()
                ) {

                    Paragraph recommendationParagraph =
                            new Paragraph(
                                    count
                                            + ". "
                                            + recommendation,
                                    normalFont
                            );

                    recommendationParagraph.setSpacingAfter(
                            6
                    );

                    document.add(
                            recommendationParagraph
                    );

                    count++;
                }

            } else {

                document.add(
                        new Paragraph(
                                "No specific recommendations "
                                        + "were generated.",
                                normalFont
                        )
                );
            }

            document.add(
                    new Paragraph(" ")
            );

            // ==================================================
            // CONCLUSION
            // ==================================================

            document.add(
                    new Paragraph(
                            "Conclusion",
                            headingFont
                    )
            );

            String conclusion =
                    buildConclusion(response);

            document.add(
                    new Paragraph(
                            conclusion,
                            normalFont
                    )
            );

            document.add(
                    new Paragraph(" ")
            );

            // ==================================================
            // FOOTER INFORMATION
            // ==================================================

            document.add(
                    new Paragraph(
                            "HeavyGuard automatically generated "
                                    + "this report based on the "
                                    + "provided water sample data.",
                            subtitleFont
                    )
            );

            document.add(
                    new Paragraph(
                            "This report is intended for "
                                    + "water-quality assessment "
                                    + "and decision support.",
                            subtitleFont
                    )
            );

            document.close();

            return output.toByteArray();

        } catch (Exception e) {

            throw new RuntimeException(
                    "Unable to generate PDF",
                    e
            );
        }
    }

    // ==========================================================
    // ADD NORMAL CELL
    // ==========================================================

    private static void addCell(
            PdfPTable table,
            String text,
            Font font) {

        PdfPCell cell =
                new PdfPCell(
                        new Phrase(
                                text,
                                font
                        )
                );

        cell.setPadding(7);

        table.addCell(cell);
    }

    // ==========================================================
    // ADD HEADER CELL
    // ==========================================================

    private static void addHeaderCell(
            PdfPTable table,
            String text) {

        Font font =
                FontFactory.getFont(
                        FontFactory.HELVETICA_BOLD,
                        10
                );

        PdfPCell cell =
                new PdfPCell(
                        new Phrase(
                                text,
                                font
                        )
                );

        cell.setHorizontalAlignment(
                Element.ALIGN_CENTER
        );

        cell.setPadding(7);

        cell.setBackgroundColor(
                new BaseColor(
                        230,
                        230,
                        230
                )
        );

        table.addCell(cell);
    }

    // ==========================================================
    // FORMAT NUMBER
    // ==========================================================

    private static String format(
            double value) {

        return String.format(
                "%.4f",
                value
        );
    }

    // ==========================================================
    // CONCLUSION
    // ==========================================================

    private static String buildConclusion(
            IndexResponse response) {

        boolean hasExceeded =
                response.getMetalResults() != null
                        &&
                response.getMetalResults()
                        .stream()
                        .anyMatch(
                                MetalResult::isExceeded
                        );

        if (hasExceeded) {

            return "The analyzed water sample shows one or "
                    + "more heavy metal concentrations above "
                    + "the permissible limits of the selected "
                    + "standard. Appropriate investigation, "
                    + "treatment and follow-up testing are "
                    + "recommended before the water is used "
                    + "for drinking.";

        }

        return "The analyzed heavy metal concentrations "
                + "are within the permissible limits of the "
                + "selected standard. Continued periodic "
                + "monitoring is recommended.";
    }
}