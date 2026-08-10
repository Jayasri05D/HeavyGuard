package com.heavyguard.heavyguard.entity;

import jakarta.persistence.*;
import lombok.*;

@Entity
@Table(name = "analysis_results")
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class AnalysisResult {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @OneToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "sample_id", nullable = false)
    private WaterSample waterSample;

    private Double hmpi;

    private Double hei;

    private Double hpi;

    private Double wqi;

    private String riskLevel;

    @Column(length = 2000)
    private String recommendation;
}