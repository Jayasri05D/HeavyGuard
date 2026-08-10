package com.heavyguard.heavyguard.indices;
import org.springframework.stereotype.Service;
import com.heavyguard.heavyguard.dto.WaterSampleRequest;

@Service
public class HPIService {

    // WHO/BIS Permissible Limits (mg/L)
    private static final double LEAD_STANDARD = 0.01;
    private static final double CADMIUM_STANDARD = 0.003;
    private static final double ARSENIC_STANDARD = 0.01;
    private static final double MERCURY_STANDARD = 0.001;
    private static final double CHROMIUM_STANDARD = 0.05;
    private static final double NICKEL_STANDARD = 0.02;

    public double calculate(WaterSampleRequest request) {

        double[] concentration = {
                request.getLead(),
                request.getCadmium(),
                request.getArsenic(),
                request.getMercury(),
                request.getChromium(),
                request.getNickel()
        };

        double[] standards = {
                LEAD_STANDARD,
                CADMIUM_STANDARD,
                ARSENIC_STANDARD,
                MERCURY_STANDARD,
                CHROMIUM_STANDARD,
                NICKEL_STANDARD
        };

        double numerator = 0;
        double denominator = 0;

        for (int i = 0; i < standards.length; i++) {

            double weight = 1.0 / standards[i];

            double qualityRating = (concentration[i] / standards[i]) * 100;

            numerator += qualityRating * weight;

            denominator += weight;
        }

        return numerator / denominator;
    }

}