package com.heavyguard.heavyguard.indices;



import com.heavyguard.heavyguard.dto.WaterSampleRequest;
import org.springframework.stereotype.Service;

@Service
public class WQIService {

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
                0.01,
                0.003,
                0.01,
                0.001,
                0.05,
                0.02
        };

        double weightedSum = 0;
        double weightSum = 0;

        for (int i = 0; i < concentration.length; i++) {

            double weight = 1.0 / standards[i];

            double qualityRating = (concentration[i] / standards[i]) * 100;

            weightedSum += qualityRating * weight;

            weightSum += weight;
        }

        return weightedSum / weightSum;
    }

}