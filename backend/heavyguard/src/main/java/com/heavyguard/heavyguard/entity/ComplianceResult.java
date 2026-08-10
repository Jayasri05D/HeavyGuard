package com.heavyguard.heavyguard.entity;

import jakarta.persistence.*;
import lombok.*;

@Entity
@Table(name = "compliance_results")
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class ComplianceResult {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @OneToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "analysis_id", nullable = false)
    private AnalysisResult analysisResult;

    private Boolean whoCompliant;

    private Boolean bisCompliant;

    private Boolean usepaCompliant;

    private String remarks;
}