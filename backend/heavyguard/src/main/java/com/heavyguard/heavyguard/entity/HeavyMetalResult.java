package com.heavyguard.heavyguard.entity;

import jakarta.persistence.*;
import lombok.*;

@Entity
@Table(name = "heavy_metal_results")
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class HeavyMetalResult {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "sample_id", nullable = false)
    private WaterSample waterSample;

    @Column(nullable = false)
    private String metalName;

    @Column(nullable = false)
    private Double detectedValue;

    @Column(nullable = false)
    private String originalUnit;

    @Column(nullable = false)
    private Double normalizedValue;

    @Column(nullable = false)
    private String normalizedUnit;
}