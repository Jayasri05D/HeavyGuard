// package com.heavyguard.heavyguard.indices;

// import org.springframework.beans.factory.annotation.Autowired;
// import org.springframework.stereotype.Service;

// import com.heavyguard.heavyguard.dto.IndexResponse;
// import com.heavyguard.heavyguard.dto.WaterSampleRequest;
// import com.heavyguard.heavyguard.indices.HEIService;
// import com.heavyguard.heavyguard.indices.HMPIService;
// import com.heavyguard.heavyguard.indices.HPIService;
// import com.heavyguard.heavyguard.indices.WQIService;

// @Service
// public class IndexCalculator {

//     @Autowired
//     private HMPIService hmpiService;

//     @Autowired
//     private HPIService hpiService;

//     @Autowired
//     private HEIService heiService;

//     @Autowired
//     private WQIService wqiService;

//     public IndexResponse calculate(WaterSampleRequest request){

//         IndexResponse response = new IndexResponse();

//         response.setHpi(
//                 hpiService.calculate(request)
//         );

//         response.setHmpi(
//                 hmpiService.calculate(request)
//         );

//         response.setHei(
//                 heiService.calculate(request)
//         );

//         response.setWqi(
//                 wqiService.calculate(request)
//         );
       
//         return response;
//     }

// }

// package com.heavyguard.heavyguard.indices;

// import org.springframework.beans.factory.annotation.Autowired;
// import org.springframework.stereotype.Service;

// import com.heavyguard.heavyguard.dto.IndexResponse;
// import com.heavyguard.heavyguard.dto.WaterSampleRequest;

// @Service
// public class IndexCalculator {

//     @Autowired
//     private HMPIService hmpiService;

//     @Autowired
//     private HPIService hpiService;

//     @Autowired
//     private HEIService heiService;

//     @Autowired
//     private WQIService wqiService;

//     public IndexResponse calculate(WaterSampleRequest request) {

//         IndexResponse response = new IndexResponse();

//         double hpi = hpiService.calculate(request);
//         double hmpi = hmpiService.calculate(request);
//         double hei = heiService.calculate(request);
//         double wqi = wqiService.calculate(request);

//         response.setHpi(hpi);
//         response.setHmpi(hmpi);
//         response.setHei(hei);
//         response.setWqi(wqi);

//         // Water Quality Classification (based on WQI)
//         if (wqi <= 50) {
//             response.setWaterQuality("Excellent");
//         } else if (wqi <= 100) {
//             response.setWaterQuality("Good");
//         } else if (wqi <= 200) {
//             response.setWaterQuality("Poor");
//         } else if (wqi <= 300) {
//             response.setWaterQuality("Very Poor");
//         } else {
//             response.setWaterQuality("Unsuitable for Drinking");
//         }

//         // Risk Level Classification (based on HMPI)
//         if (hmpi < 15) {
//             response.setRiskLevel("Low");
//         } else if (hmpi < 30) {
//             response.setRiskLevel("Moderate");
//         } else {
//             response.setRiskLevel("High");
//         }

//         return response;
//     }
// }


package com.heavyguard.heavyguard.indices;

import com.heavyguard.heavyguard.dto.IndexResponse;
import com.heavyguard.heavyguard.dto.MetalResult;
import com.heavyguard.heavyguard.dto.WaterSampleRequest;
import com.heavyguard.heavyguard.service.AnalysisService;
import com.heavyguard.heavyguard.service.ComplianceService;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class IndexCalculator {

    @Autowired
    private HMPIService hmpiService;

    @Autowired
    private HPIService hpiService;

    @Autowired
    private HEIService heiService;

    @Autowired
    private WQIService wqiService;

    @Autowired
    private ComplianceService complianceService;

    @Autowired
    private AnalysisService analysisService;

    // ==========================================================
    // MAIN CALCULATION
    // ==========================================================

    public IndexResponse calculate(
            WaterSampleRequest request) {

        IndexResponse response =
                new IndexResponse();

        // ------------------------------------------------------
        // 1. CALCULATE INDICES
        // ------------------------------------------------------

        double hpi =
                hpiService.calculate(request);

        double hmpi =
                hmpiService.calculate(request);

        double hei =
                heiService.calculate(request);

        double wqi =
                wqiService.calculate(request);

        response.setHpi(hpi);
        response.setHmpi(hmpi);
        response.setHei(hei);
        response.setWqi(wqi);

        // ------------------------------------------------------
        // 2. WATER QUALITY
        // ------------------------------------------------------

        String waterQuality =
                analysisService.getWaterQuality(wqi);

        response.setWaterQuality(
                waterQuality
        );

        // ------------------------------------------------------
        // 3. RISK LEVEL
        //
        // Keeping your EXISTING HeavyGuard logic:
        // risk is based on HMPI.
        // ------------------------------------------------------

        String riskLevel;

        if (hmpi < 15) {

            riskLevel = "Low";

        } else if (hmpi < 30) {

            riskLevel = "Moderate";

        } else {

            riskLevel = "High";
        }

        response.setRiskLevel(
                riskLevel
        );

        // ------------------------------------------------------
        // 4. SELECTED STANDARD
        //
        // For now we use BIS.
        // Later the user can select BIS/WHO/USEPA.
        // ------------------------------------------------------

        String selectedStandard = "BIS";

        response.setSelectedStandard(
                selectedStandard
        );

        // ------------------------------------------------------
        // 5. ANALYZE EACH HEAVY METAL
        // ------------------------------------------------------

        List<MetalResult> metalResults =
                complianceService.analyzeMetals(
                        request,
                        selectedStandard
                );

        response.setMetalResults(
                metalResults
        );

        // ------------------------------------------------------
        // 6. GENERATE RECOMMENDATIONS
        // ------------------------------------------------------

        List<String> recommendations =
                analysisService.generateRecommendations(
                        metalResults,
                        riskLevel
                );

        response.setRecommendations(
                recommendations
        );

        return response;
    }
}