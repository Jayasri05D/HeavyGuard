package com.heavyguard.heavyguard.repository;

import com.heavyguard.heavyguard.entity.WaterSample;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

@Repository
public interface WaterSampleRepository extends JpaRepository<WaterSample, Long> {
}