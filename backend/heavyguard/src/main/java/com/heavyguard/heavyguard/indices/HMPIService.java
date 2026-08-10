package com.heavyguard.heavyguard.indices;

import com.heavyguard.heavyguard.dto.WaterSampleRequest;
import org.springframework.stereotype.Service;

@Service
public class HMPIService {

    public double calculate(WaterSampleRequest request) {

        double total = 0;

        total += request.getLead() / 0.01;
        total += request.getCadmium() / 0.003;
        total += request.getArsenic() / 0.01;
        total += request.getMercury() / 0.001;
        total += request.getChromium() / 0.05;
        total += request.getNickel() / 0.02;

        return total / 6.0;
    }

}