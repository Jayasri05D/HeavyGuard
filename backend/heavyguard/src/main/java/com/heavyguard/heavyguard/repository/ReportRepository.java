package com.heavyguard.heavyguard.repository;

import com.heavyguard.heavyguard.entity.Report;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.Optional;

@Repository
public interface ReportRepository extends JpaRepository<Report, Long> {

    Optional<Report> findByAnalysisResultId(Long analysisId);

}