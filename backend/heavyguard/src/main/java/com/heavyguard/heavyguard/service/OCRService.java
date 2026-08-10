package com.heavyguard.heavyguard.service;

import com.heavyguard.heavyguard.client.OCRClient;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.io.File;

@Service
public class OCRService {

    @Autowired
    private OCRClient ocrClient;

    /**
     * Extract text from a PDF or image using the FastAPI OCR service.
     *
     * @param file PDF or image file
     * @return Extracted text
     */
    public String extractText(File file) {

        try {

            return ocrClient.extractText(file);

        } catch (Exception e) {

            throw new RuntimeException(
                    "Failed to extract text using OCR service.",
                    e
            );
        }
    }

    /**
     * Check whether the OCR service is available.
     *
     * @return true if the service is running
     */
    public boolean isOCRAvailable() {
        return ocrClient.isServiceAvailable();
    }
}