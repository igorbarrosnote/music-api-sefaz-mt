package com.musicapi.entity;
import jakarta.persistence.*;
import lombok.*;
@Entity @Table(name = "album_images")
@Data @NoArgsConstructor @AllArgsConstructor @Builder
public class AlbumImage {
    @Id @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;
    @Column(name = "album_id", nullable = false)
    private Long albumId;
    @Column(nullable = false)
    private String fileName;
    private String contentType;
}