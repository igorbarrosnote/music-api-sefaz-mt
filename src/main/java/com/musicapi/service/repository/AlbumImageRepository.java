package com.musicapi.service.repository;
import com.musicapi.entity.AlbumImage;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;
@Repository
public interface AlbumImageRepository extends JpaRepository<AlbumImage, Long> {
}