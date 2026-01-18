package com.musicapi.dto;

import lombok.Data;
import java.util.Set;

@Data
public class AlbumDTO {
    private Long id;
    private String title;
    private Integer releaseYear;
    private String genre;
    private Set<String> artistNames;
}