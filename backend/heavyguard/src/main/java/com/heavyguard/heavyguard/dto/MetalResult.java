package com.heavyguard.heavyguard.dto;

public class MetalResult {

    private String metal;
    private String symbol;
    private double measuredValue;
    private double permissibleLimit;
    private String unit;
    private boolean exceeded;
    private double exceedanceRatio;
    private String status;

    public MetalResult() {
    }

    public MetalResult(
            String metal,
            String symbol,
            double measuredValue,
            double permissibleLimit,
            String unit,
            boolean exceeded,
            double exceedanceRatio,
            String status) {

        this.metal = metal;
        this.symbol = symbol;
        this.measuredValue = measuredValue;
        this.permissibleLimit = permissibleLimit;
        this.unit = unit;
        this.exceeded = exceeded;
        this.exceedanceRatio = exceedanceRatio;
        this.status = status;
    }

    public String getMetal() {
        return metal;
    }

    public void setMetal(String metal) {
        this.metal = metal;
    }

    public String getSymbol() {
        return symbol;
    }

    public void setSymbol(String symbol) {
        this.symbol = symbol;
    }

    public double getMeasuredValue() {
        return measuredValue;
    }

    public void setMeasuredValue(double measuredValue) {
        this.measuredValue = measuredValue;
    }

    public double getPermissibleLimit() {
        return permissibleLimit;
    }

    public void setPermissibleLimit(double permissibleLimit) {
        this.permissibleLimit = permissibleLimit;
    }

    public String getUnit() {
        return unit;
    }

    public void setUnit(String unit) {
        this.unit = unit;
    }

    public boolean isExceeded() {
        return exceeded;
    }

    public void setExceeded(boolean exceeded) {
        this.exceeded = exceeded;
    }

    public double getExceedanceRatio() {
        return exceedanceRatio;
    }

    public void setExceedanceRatio(double exceedanceRatio) {
        this.exceedanceRatio = exceedanceRatio;
    }

    public String getStatus() {
        return status;
    }

    public void setStatus(String status) {
        this.status = status;
    }
}