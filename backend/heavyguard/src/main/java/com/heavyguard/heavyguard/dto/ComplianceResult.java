package com.heavyguard.heavyguard.dto;

import java.util.LinkedHashMap;
import java.util.Map;

public class ComplianceResult {

    private boolean compliant;
    private Map<String, String> parameterStatus = new LinkedHashMap<>();

    public boolean isCompliant() {
        return compliant;
    }

    public void setCompliant(boolean compliant) {
        this.compliant = compliant;
    }

    public Map<String, String> getParameterStatus() {
        return parameterStatus;
    }

    public void setParameterStatus(Map<String, String> parameterStatus) {
        this.parameterStatus = parameterStatus;
    }
}