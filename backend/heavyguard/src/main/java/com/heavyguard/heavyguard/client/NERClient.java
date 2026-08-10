package com.heavyguard.heavyguard.client;

import org.springframework.beans.factory.annotation.Value;
import org.springframework.http.*;
import org.springframework.stereotype.Component;
import org.springframework.web.client.RestTemplate;

@Component
public class NERClient {

    private final RestTemplate restTemplate;

    @Value("${fastapi.base-url}")
    private String fastApiBaseUrl;

    public NERClient(RestTemplate restTemplate) {
        this.restTemplate = restTemplate;
    }

    /**
     * Extract heavy metal entities from text.
     *
     * Calls:
     * POST http://localhost:8000/ner
     */
    public String extractEntities(String text) {

        String url = fastApiBaseUrl + "/ner";

        HttpHeaders headers = new HttpHeaders();
        headers.setContentType(MediaType.APPLICATION_JSON);

        String body = String.format(
                "{\"text\":\"%s\"}",
                text.replace("\"", "\\\"")
        );

        HttpEntity<String> request = new HttpEntity<>(body, headers);

        ResponseEntity<String> response = restTemplate.exchange(
                url,
                HttpMethod.POST,
                request,
                String.class
        );

        return response.getBody();
    }

    /**
     * Check if the NER service is running.
     */
    public boolean isServiceAvailable() {

        try {

            ResponseEntity<String> response = restTemplate.getForEntity(
                    fastApiBaseUrl + "/health",
                    String.class
            );

            return response.getStatusCode().is2xxSuccessful();

        } catch (Exception e) {

            return false;
        }
    }
}