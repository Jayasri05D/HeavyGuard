package com.heavyguard.heavyguard.controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.CrossOrigin;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import com.heavyguard.heavyguard.dto.IndexResponse;
import com.heavyguard.heavyguard.dto.WaterSampleRequest;
import com.heavyguard.heavyguard.indices.IndexCalculator;

@RestController
@RequestMapping("/api")
@CrossOrigin("*")
public class IndexController {

    @Autowired
    private IndexCalculator calculator;

    @PostMapping("/calculate")
    public IndexResponse calculate(
            @RequestBody WaterSampleRequest request){

        return calculator.calculate(request);
    }

}
