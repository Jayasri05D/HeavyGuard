package com.heavyguard.heavyguard.entity;

import jakarta.persistence.*;
import lombok.*;
import java.time.LocalDate;
import java.time.LocalDateTime;
import com.heavyguard.heavyguard.entity.Location;
@Entity
@Table(name = "water_samples")
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class WaterSample {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(nullable = false)
    private String sampleName;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "location_id", nullable = false)
    private Location location;

    private LocalDate collectionDate;

    @Column(nullable = false)
    private String uploadedPdf;

    @Column(nullable = false)
    private LocalDateTime uploadedAt;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "uploaded_by", nullable = false)
    private User uploadedBy;
}
