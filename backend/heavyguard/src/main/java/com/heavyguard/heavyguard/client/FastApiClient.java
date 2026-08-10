package com.heavyguard.heavyguard.client;

import com.heavyguard.heavyguard.dto.WaterSampleRequest;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.http.*;
import org.springframework.stereotype.Component;
import org.springframework.web.client.RestTemplate;

@Component
public class FastApiClient {

    private final RestTemplate restTemplate;

    @Value("${fastapi.base-url}")
    private String fastApiBaseUrl;

    // public FastApiClient() {
    //     this.restTemplate = new RestTemplate();
    // }
 public FastApiClient(RestTemplate restTemplate) {
        this.restTemplate = restTemplate;
    }
    /**
     * Calls FastAPI OCR endpoint
     */
    public String performOCR(String filePath) {

        String url = fastApiBaseUrl + "/ocr";

        HttpHeaders headers = new HttpHeaders();
        headers.setContentType(MediaType.APPLICATION_JSON);

        HttpEntity<String> request =
                new HttpEntity<>("{\"filePath\":\"" + filePath + "\"}", headers);

        ResponseEntity<String> response = restTemplate.exchange(
                url,
                HttpMethod.POST,
                request,
                String.class
        );

        return response.getBody();
    }

    /**
     * Calls FastAPI NER endpoint
     */
    public String extractEntities(String extractedText) {

        String url = fastApiBaseUrl + "/ner";

        HttpHeaders headers = new HttpHeaders();
        headers.setContentType(MediaType.APPLICATION_JSON);

        HttpEntity<String> request =
                new HttpEntity<>("{\"text\":\"" + extractedText + "\"}", headers);

        ResponseEntity<String> response = restTemplate.exchange(
                url,
                HttpMethod.POST,
                request,
                String.class
        );

        return response.getBody();
    }

    /**
     * Calls FastAPI unit normalization endpoint
     */
    public String normalizeUnits(String json) {

        String url = fastApiBaseUrl + "/normalize";

        HttpHeaders headers = new HttpHeaders();
        headers.setContentType(MediaType.APPLICATION_JSON);

        HttpEntity<String> request =
                new HttpEntity<>(json, headers);

        ResponseEntity<String> response = restTemplate.exchange(
                url,
                HttpMethod.POST,
                request,
                String.class
        );

        return response.getBody();
    }

    /**
     * Example ML prediction endpoint
     */
    public String predictRisk(WaterSampleRequest requestData) {

        String url = fastApiBaseUrl + "/predict";

        HttpHeaders headers = new HttpHeaders();
        headers.setContentType(MediaType.APPLICATION_JSON);

        HttpEntity<WaterSampleRequest> request =
                new HttpEntity<>(requestData, headers);

        ResponseEntity<String> response = restTemplate.exchange(
                url,
                HttpMethod.POST,
                request,
                String.class
        );

        return response.getBody();
    }
}