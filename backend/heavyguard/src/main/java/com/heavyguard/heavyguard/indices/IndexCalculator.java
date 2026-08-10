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

package com.heavyguard.heavyguard.indices;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.heavyguard.heavyguard.dto.IndexResponse;
import com.heavyguard.heavyguard.dto.WaterSampleRequest;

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

    public IndexResponse calculate(WaterSampleRequest request) {

        IndexResponse response = new IndexResponse();

        double hpi = hpiService.calculate(request);
        double hmpi = hmpiService.calculate(request);
        double hei = heiService.calculate(request);
        double wqi = wqiService.calculate(request);

        response.setHpi(hpi);
        response.setHmpi(hmpi);
        response.setHei(hei);
        response.setWqi(wqi);

        // Water Quality Classification (based on WQI)
        if (wqi <= 50) {
            response.setWaterQuality("Excellent");
        } else if (wqi <= 100) {
            response.setWaterQuality("Good");
        } else if (wqi <= 200) {
            response.setWaterQuality("Poor");
        } else if (wqi <= 300) {
            response.setWaterQuality("Very Poor");
        } else {
            response.setWaterQuality("Unsuitable for Drinking");
        }

        // Risk Level Classification (based on HMPI)
        if (hmpi < 15) {
            response.setRiskLevel("Low");
        } else if (hmpi < 30) {
            response.setRiskLevel("Moderate");
        } else {
            response.setRiskLevel("High");
        }

        return response;
    }
}