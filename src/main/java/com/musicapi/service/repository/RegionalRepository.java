package com.musicapi.service.repository;

import com.musicapi.entity.Regional;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

@Repository
public interface RegionalRepository extends JpaRepository<Regional, Long> {
    @Query("SELECT r FROM Regional r WHERE UPPER(r.name) LIKE UPPER(CONCAT('%', :name, '%'))")
    Page<Regional> findByNameContainingIgnoreCase(@Param("name") String name, Pageable pageable);
}