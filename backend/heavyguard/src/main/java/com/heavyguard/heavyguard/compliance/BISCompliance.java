package com.heavyguard.heavyguard.compliance;

import com.heavyguard.heavyguard.dto.ComplianceResult;
import com.heavyguard.heavyguard.dto.WaterSampleRequest;

public class BISCompliance {

    // BIS IS 10500 permissible limits (mg/L)
    private static final double LEAD_LIMIT = 0.01;
    private static final double CADMIUM_LIMIT = 0.003;
    private static final double ARSENIC_LIMIT = 0.01;
    private static final double MERCURY_LIMIT = 0.001;
    private static final double CHROMIUM_LIMIT = 0.05;
    private static final double NICKEL_LIMIT = 0.02;

    public static ComplianceResult checkCompliance(WaterSampleRequest request) {

        ComplianceResult result = new ComplianceResult();

        boolean compliant = true;

        compliant &= check(result, "Lead",
                request.getLead(), LEAD_LIMIT);

        compliant &= check(result, "Cadmium",
                request.getCadmium(), CADMIUM_LIMIT);

        compliant &= check(result, "Arsenic",
                request.getArsenic(), ARSENIC_LIMIT);

        compliant &= check(result, "Mercury",
                request.getMercury(), MERCURY_LIMIT);

        compliant &= check(result, "Chromium",
                request.getChromium(), CHROMIUM_LIMIT);

        compliant &= check(result, "Nickel",
                request.getNickel(), NICKEL_LIMIT);

        result.setCompliant(compliant);

        return result;
    }

    private static boolean check(
            ComplianceResult result,
            String parameter,
            Double value,
            double limit) {

        if (value == null) {
            result.getParameterStatus()
                    .put(parameter, "No Data");
            return false;
        }

        if (value <= limit) {

            result.getParameterStatus()
                    .put(parameter,
                            "Compliant (Limit: " + limit + " mg/L)");

            return true;

        } else {

            result.getParameterStatus()
                    .put(parameter,
                            "Exceeded (Limit: " + limit + " mg/L)");

            return false;
        }
    }

}