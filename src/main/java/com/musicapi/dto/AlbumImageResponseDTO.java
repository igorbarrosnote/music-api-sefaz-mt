package com.musicapi.dto;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

@Data
@Builder
@AllArgsConstructor
@NoArgsConstructor
public class AlbumImageResponseDTO {
    private Long id;
    private String url;
    private String bucket;
    private String objectName;
}