package com.heavyguard.heavyguard.indices;

import org.springframework.stereotype.Service;
import com.heavyguard.heavyguard.dto.WaterSampleRequest;
import org.springframework.stereotype.Service;

@Service
public class HEIService {

    public double calculate(WaterSampleRequest request) {

        double hei = 0;

        hei += request.getLead() / 0.01;
        hei += request.getCadmium() / 0.003;
        hei += request.getArsenic() / 0.01;
        hei += request.getMercury() / 0.001;
        hei += request.getChromium() / 0.05;
        hei += request.getNickel() / 0.02;

        return hei;
    }

}