// package com.heavyguard.heavyguard.service;

// import com.heavyguard.heavyguard.compliance.IS10500Compliance;
// import com.heavyguard.heavyguard.compliance.USEPACompliance;
// import com.heavyguard.heavyguard.compliance.WHOCompliance;
// import com.heavyguard.heavyguard.dto.ComplianceResult;
// import com.heavyguard.heavyguard.dto.WaterSampleRequest;
// import org.springframework.stereotype.Service;

// import java.util.LinkedHashMap;
// import java.util.Map;

// @Service
// public class ComplianceService {

//     /**
//      * Check compliance against all supported standards.
//      */
//     public Map<String, ComplianceResult> checkAllStandards(
//             WaterSampleRequest request) {

//         Map<String, ComplianceResult> results = new LinkedHashMap<>();

//         results.put("WHO",
//                 WHOCompliance.checkCompliance(request));

//         results.put("USEPA",
//                 USEPACompliance.checkCompliance(request));

//         results.put("IS10500",
//                 IS10500Compliance.checkCompliance(request));

//         return results;
//     }

//     /**
//      * Check WHO compliance only.
//      */
//     public ComplianceResult checkWHO(WaterSampleRequest request) {
//         return WHOCompliance.checkCompliance(request);
//     }

//     /**
//      * Check USEPA compliance only.
//      */
//     public ComplianceResult checkUSEPA(WaterSampleRequest request) {
//         return USEPACompliance.checkCompliance(request);
//     }

//     /**
//      * Check BIS IS 10500 compliance only.
//      */
//     public ComplianceResult checkIS10500(WaterSampleRequest request) {
//         return IS10500Compliance.checkCompliance(request);
//     }
// }

package com.heavyguard.heavyguard.service;

import com.heavyguard.heavyguard.dto.MetalResult;
import com.heavyguard.heavyguard.dto.WaterSampleRequest;
import org.springframework.stereotype.Service;

import java.util.ArrayList;
import java.util.List;

@Service
public class ComplianceService {

    public List<MetalResult> analyzeMetals(
            WaterSampleRequest request,
            String standard) {

        List<MetalResult> results = new ArrayList<>();

        String selectedStandard =
                standard == null
                        ? "BIS"
                        : standard.toUpperCase();

        // ------------------------------------------------------
        // GET LIMITS
        // ------------------------------------------------------

        double leadLimit;
        double cadmiumLimit;
        double arsenicLimit;
        double mercuryLimit;
        double chromiumLimit;
        double nickelLimit;

        switch (selectedStandard) {

            case "WHO":

                leadLimit = 0.01;
                cadmiumLimit = 0.003;
                arsenicLimit = 0.01;
                mercuryLimit = 0.006;
                chromiumLimit = 0.05;
                nickelLimit = 0.07;

                break;

            case "USEPA":

                leadLimit = 0.015;
                cadmiumLimit = 0.005;
                arsenicLimit = 0.010;
                mercuryLimit = 0.002;
                chromiumLimit = 0.100;
                nickelLimit = 0.100;

                break;

            case "IS10500":
            case "BIS":
            default:

                leadLimit = 0.01;
                cadmiumLimit = 0.003;
                arsenicLimit = 0.01;
                mercuryLimit = 0.001;
                chromiumLimit = 0.05;
                nickelLimit = 0.02;

                break;
        }

        // ------------------------------------------------------
        // ANALYZE EACH METAL
        // ------------------------------------------------------

        results.add(
                analyzeMetal(
                        "Lead",
                        "Pb",
                        request.getLead(),
                        leadLimit
                )
        );

        results.add(
                analyzeMetal(
                        "Cadmium",
                        "Cd",
                        request.getCadmium(),
                        cadmiumLimit
                )
        );

        results.add(
                analyzeMetal(
                        "Arsenic",
                        "As",
                        request.getArsenic(),
                        arsenicLimit
                )
        );

        results.add(
                analyzeMetal(
                        "Mercury",
                        "Hg",
                        request.getMercury(),
                        mercuryLimit
                )
        );

        results.add(
                analyzeMetal(
                        "Chromium",
                        "Cr",
                        request.getChromium(),
                        chromiumLimit
                )
        );

        results.add(
                analyzeMetal(
                        "Nickel",
                        "Ni",
                        request.getNickel(),
                        nickelLimit
                )
        );

        return results;
    }

    // ==========================================================
    // ANALYZE ONE METAL
    // ==========================================================

    private MetalResult analyzeMetal(
            String metal,
            String symbol,
            double measuredValue,
            double limit) {

        boolean exceeded =
                measuredValue > limit;

        double ratio = 0.0;

        if (limit > 0) {
            ratio = measuredValue / limit;
        }

        String status =
                exceeded
                        ? "EXCEEDED"
                        : "WITHIN LIMIT";

        return new MetalResult(
                metal,
                symbol,
                measuredValue,
                limit,
                "mg/L",
                exceeded,
                ratio,
                status
        );
    }
}