package com.heavyguard.heavyguard.service;

import com.fasterxml.jackson.databind.ObjectMapper;
import com.heavyguard.heavyguard.client.NERClient;
import com.heavyguard.heavyguard.dto.WaterSampleRequest;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

@Service
public class NERService {

    @Autowired
    private NERClient nerClient;

    @Autowired
    private ObjectMapper objectMapper;

    /**
     * Extract heavy metal values from OCR text.
     *
     * @param extractedText Text obtained from OCR
     * @return WaterSampleRequest containing extracted metal concentrations
     */
    public WaterSampleRequest extractParameters(String extractedText) {

        try {

            String response = nerClient.extractEntities(extractedText);

            return objectMapper.readValue(response, WaterSampleRequest.class);

        } catch (Exception e) {

            throw new RuntimeException(
                    "Failed to extract parameters using NER service.",
                    e
            );

        }
    }

    /**
     * Checks whether the NER service is available.
     */
    public boolean isNERAvailable() {
        return nerClient.isServiceAvailable();
    }
}