// package com.heavyguard.heavyguard.service;

// import org.springframework.stereotype.Service;

// @Service
// public class AnalysisService {

//     public String getWaterQuality(double wqi) {

//         if (wqi <= 50) {
//             return "Excellent";
//         } else if (wqi <= 100) {
//             return "Good";
//         } else if (wqi <= 200) {
//             return "Poor";
//         } else if (wqi <= 300) {
//             return "Very Poor";
//         } else {
//             return "Unsuitable for Drinking";
//         }
//     }

//     public String getRiskLevel(double wqi) {

//         if (wqi <= 50) {
//             return "Low";
//         } else if (wqi <= 100) {
//             return "Moderate";
//         } else if (wqi <= 200) {
//             return "High";
//         } else if (wqi <= 300) {
//             return "Very High";
//         } else {
//             return "Critical";
//         }
//     }
// }

// package com.heavyguard.heavyguard.service;

// import com.heavyguard.heavyguard.dto.MetalResult;
// import org.springframework.stereotype.Service;

// import java.util.ArrayList;
// import java.util.List;

// @Service
// public class AnalysisService {

//     // ==========================================================
//     // WATER QUALITY CLASSIFICATION
//     // ==========================================================

//     public String getWaterQuality(double wqi) {

//         if (wqi <= 50) {
//             return "Excellent";
//         } else if (wqi <= 100) {
//             return "Good";
//         } else if (wqi <= 200) {
//             return "Poor";
//         } else if (wqi <= 300) {
//             return "Very Poor";
//         } else {
//             return "Unsuitable for Drinking";
//         }
//     }

//     // ==========================================================
//     // RISK LEVEL
//     // ==========================================================

//     public String getRiskLevel(double wqi) {

//         if (wqi <= 50) {
//             return "Low";
//         } else if (wqi <= 100) {
//             return "Moderate";
//         } else if (wqi <= 200) {
//             return "High";
//         } else if (wqi <= 300) {
//             return "Very High";
//         } else {
//             return "Critical";
//         }
//     }

//     // ==========================================================
//     // CREATE METAL RESULT
//     // ==========================================================

//     public MetalResult analyzeMetal(
//             String metal,
//             String symbol,
//             double measuredValue,
//             double permissibleLimit) {

//         boolean exceeded =
//                 measuredValue > permissibleLimit;

//         double exceedanceRatio = 0.0;

//         if (permissibleLimit > 0) {
//             exceedanceRatio =
//                     measuredValue / permissibleLimit;
//         }

//         String status;

//         if (exceeded) {
//             status = "EXCEEDED";
//         } else {
//             status = "WITHIN LIMIT";
//         }

//         return new MetalResult(
//                 metal,
//                 symbol,
//                 measuredValue,
//                 permissibleLimit,
//                 "mg/L",
//                 exceeded,
//                 exceedanceRatio,
//                 status
//         );
//     }

//     // ==========================================================
//     // GENERATE RECOMMENDATIONS
//     // ==========================================================

//     public List<String> generateRecommendations(
//             List<MetalResult> metalResults,
//             String riskLevel) {

//         List<String> recommendations =
//                 new ArrayList<>();

//         boolean hasExceededMetal =
//                 metalResults.stream()
//                         .anyMatch(
//                                 MetalResult::isExceeded
//                         );

//         // ------------------------------------------------------
//         // GENERAL RECOMMENDATION
//         // ------------------------------------------------------

//         if (hasExceededMetal) {

//             recommendations.add(
//                     "Do not use untreated water for drinking "
//                     + "until the contamination has been assessed."
//             );

//             recommendations.add(
//                     "Identify and control the potential source "
//                     + "of heavy metal contamination."
//             );

//             recommendations.add(
//                     "Consider appropriate water treatment "
//                     + "based on the metals detected."
//             );

//             recommendations.add(
//                     "Conduct a follow-up laboratory test "
//                     + "after treatment."
//             );
//         }

//         // ------------------------------------------------------
//         // RISK-BASED RECOMMENDATION
//         // ------------------------------------------------------

//         if ("Critical".equalsIgnoreCase(riskLevel)
//                 || "Very High".equalsIgnoreCase(riskLevel)) {

//             recommendations.add(
//                     "Professional water-quality assessment "
//                     + "is strongly recommended before using "
//                     + "the water for drinking."
//             );
//         }

//         // ------------------------------------------------------
//         // METAL-SPECIFIC RECOMMENDATIONS
//         // ------------------------------------------------------

//         for (MetalResult result : metalResults) {

//             if (!result.isExceeded()) {
//                 continue;
//             }

//             String symbol =
//                     result.getSymbol();

//             switch (symbol.toUpperCase()) {

//                 case "PB":

//                     recommendations.add(
//                             "Lead (Pb) exceeds the permissible "
//                             + "limit. Investigate possible sources "
//                             + "such as plumbing materials, industrial "
//                             + "contamination, or battery-related waste."
//                     );

//                     recommendations.add(
//                             "Consider treatment technologies "
//                             + "designed for lead removal, followed "
//                             + "by laboratory verification."
//                     );

//                     break;

//                 case "CD":

//                     recommendations.add(
//                             "Cadmium (Cd) exceeds the permissible "
//                             + "limit. Investigate industrial discharge, "
//                             + "fertilizer contamination, or other "
//                             + "potential sources."
//                     );

//                     break;

//                 case "AS":

//                     recommendations.add(
//                             "Arsenic (As) exceeds the permissible "
//                             + "limit. Further assessment and an "
//                             + "appropriate arsenic-removal treatment "
//                             + "are recommended."
//                     );

//                     break;

//                 case "HG":

//                     recommendations.add(
//                             "Mercury (Hg) exceeds the permissible "
//                             + "limit. Investigate possible industrial "
//                             + "or chemical contamination sources."
//                     );

//                     break;

//                 case "CR":

//                     recommendations.add(
//                             "Chromium (Cr) exceeds the permissible "
//                             + "limit. Investigate industrial or "
//                             + "wastewater-related contamination."
//                     );

//                     break;

//                 case "NI":

//                     recommendations.add(
//                             "Nickel (Ni) exceeds the permissible "
//                             + "limit. Investigate possible industrial "
//                             + "or geological sources."
//                     );

//                     break;
//             }
//         }

//         // ------------------------------------------------------
//         // NO EXCEEDANCE
//         // ------------------------------------------------------

//         if (!hasExceededMetal) {

//             recommendations.add(
//                     "All analyzed heavy metals are within "
//                     + "the configured permissible limits."
//             );

//             recommendations.add(
//                     "Continue periodic water-quality monitoring."
//             );
//         }

//         return recommendations;
//     }
// }


package com.heavyguard.heavyguard.service;

import com.heavyguard.heavyguard.dto.MetalResult;
import org.springframework.stereotype.Service;

import java.util.ArrayList;
import java.util.List;

@Service
public class AnalysisService {

    // ==========================================================
    // WATER QUALITY
    // ==========================================================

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

    // ==========================================================
    // RISK LEVEL
    // ==========================================================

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

    // ==========================================================
    // RECOMMENDATIONS
    // ==========================================================

    public List<String> generateRecommendations(
            List<MetalResult> metalResults,
            String riskLevel) {

        List<String> recommendations =
                new ArrayList<>();

        boolean hasExceeded =
                metalResults.stream()
                        .anyMatch(
                                MetalResult::isExceeded
                        );

        // ------------------------------------------------------
        // GENERAL RECOMMENDATIONS
        // ------------------------------------------------------

        if (hasExceeded) {

            recommendations.add(
                    "Avoid using untreated water for drinking "
                    + "until the contamination is assessed."
            );

            recommendations.add(
                    "Identify and control the potential source "
                    + "of heavy metal contamination."
            );

            recommendations.add(
                    "Consider an appropriate treatment method "
                    + "for the detected contaminants."
            );

            recommendations.add(
                    "Perform a follow-up laboratory test after "
                    + "treatment."
            );
        }

        // ------------------------------------------------------
        // RISK BASED
        // ------------------------------------------------------

        if (riskLevel.equalsIgnoreCase("Critical")
                || riskLevel.equalsIgnoreCase("Very High")) {

            recommendations.add(
                    "Professional water-quality assessment "
                    + "is strongly recommended before using "
                    + "the water for drinking."
            );
        }

        // ------------------------------------------------------
        // METAL SPECIFIC
        // ------------------------------------------------------

        for (MetalResult result : metalResults) {

            if (!result.isExceeded()) {
                continue;
            }

            switch (result.getSymbol().toUpperCase()) {

                case "PB":

                    recommendations.add(
                            "Lead (Pb) exceeds the selected "
                            + "permissible limit. Investigate "
                            + "possible sources such as plumbing "
                            + "materials, industrial contamination "
                            + "or battery-related waste."
                    );

                    break;

                case "CD":

                    recommendations.add(
                            "Cadmium (Cd) exceeds the selected "
                            + "permissible limit. Investigate "
                            + "possible industrial discharge, "
                            + "fertilizer contamination or waste."
                    );

                    break;

                case "AS":

                    recommendations.add(
                            "Arsenic (As) exceeds the selected "
                            + "permissible limit. Further assessment "
                            + "and an appropriate arsenic-removal "
                            + "treatment should be considered."
                    );

                    break;

                case "HG":

                    recommendations.add(
                            "Mercury (Hg) exceeds the selected "
                            + "permissible limit. Investigate "
                            + "possible industrial or chemical "
                            + "contamination."
                    );

                    break;

                case "CR":

                    recommendations.add(
                            "Chromium (Cr) exceeds the selected "
                            + "permissible limit. Investigate "
                            + "possible industrial or wastewater "
                            + "contamination."
                    );

                    break;

                case "NI":

                    recommendations.add(
                            "Nickel (Ni) exceeds the selected "
                            + "permissible limit. Investigate "
                            + "possible industrial or geological "
                            + "sources."
                    );

                    break;
            }
        }

        // ------------------------------------------------------
        // EVERYTHING WITHIN LIMIT
        // ------------------------------------------------------

        if (!hasExceeded) {

            recommendations.add(
                    "All analyzed heavy metals are within "
                    + "the selected permissible limits."
            );

            recommendations.add(
                    "Continue periodic monitoring of water quality."
            );
        }

        return recommendations;
    }
}