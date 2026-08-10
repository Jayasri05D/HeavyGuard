package com.heavyguard.heavyguard.service;

import com.heavyguard.heavyguard.compliance.IS10500Compliance;
import com.heavyguard.heavyguard.compliance.USEPACompliance;
import com.heavyguard.heavyguard.compliance.WHOCompliance;
import com.heavyguard.heavyguard.dto.ComplianceResult;
import com.heavyguard.heavyguard.dto.WaterSampleRequest;
import org.springframework.stereotype.Service;

import java.util.LinkedHashMap;
import java.util.Map;

@Service
public class ComplianceService {

    /**
     * Check compliance against all supported standards.
     */
    public Map<String, ComplianceResult> checkAllStandards(
            WaterSampleRequest request) {

        Map<String, ComplianceResult> results = new LinkedHashMap<>();

        results.put("WHO",
                WHOCompliance.checkCompliance(request));

        results.put("USEPA",
                USEPACompliance.checkCompliance(request));

        results.put("IS10500",
                IS10500Compliance.checkCompliance(request));

        return results;
    }

    /**
     * Check WHO compliance only.
     */
    public ComplianceResult checkWHO(WaterSampleRequest request) {
        return WHOCompliance.checkCompliance(request);
    }

    /**
     * Check USEPA compliance only.
     */
    public ComplianceResult checkUSEPA(WaterSampleRequest request) {
        return USEPACompliance.checkCompliance(request);
    }

    /**
     * Check BIS IS 10500 compliance only.
     */
    public ComplianceResult checkIS10500(WaterSampleRequest request) {
        return IS10500Compliance.checkCompliance(request);
    }
}