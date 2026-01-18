package com.musicapi.controller;

import com.musicapi.dto.AlbumImageResponseDTO;
import com.musicapi.service.AlbumImageService;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.security.SecurityRequirement;
import io.swagger.v3.oas.annotations.tags.Tag;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.http.ResponseEntity;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.multipart.MultipartFile;

import java.util.List;

@Slf4j
@RestController
@RequiredArgsConstructor
@RequestMapping("/api/v1/album-images")
@Tag(name = "Album Images", description = "Gerencia imagens de álbuns no MinIO")
@SecurityRequirement(name = "bearerAuth")
public class AlbumImageController {

    private final AlbumImageService albumImageService;

    @Operation(summary = "Faz upload de imagem para álbum", description = "Salva imagem no bucket com prefixo album-covers/{albumId}/")
    @PostMapping("/{albumId}")
    @PreAuthorize("hasRole('USER')") // Comente se bloquear admin
    public ResponseEntity<AlbumImageResponseDTO> uploadImage(
            @PathVariable Long albumId,
            @RequestParam("file") MultipartFile file) {
        log.info("=== CONTROLLER uploadImage chamado albumId={} file={} ===", albumId, file.getOriginalFilename());
        AlbumImageResponseDTO response = albumImageService.uploadImage(file, albumId);
        log.info("=== CONTROLLER uploadImage sucesso albumId={} ===", albumId);
        return ResponseEntity.ok(response);
    }

    @Operation(summary = "Lista imagens do álbum", description = "Retorna todas as imagens do prefixo album-covers/{albumId}/")
    @GetMapping("/{albumId}")
    @PreAuthorize("hasRole('USER')") // Comente se bloquear admin
    public ResponseEntity<List<AlbumImageResponseDTO>> getAlbumImages(@PathVariable Long albumId) {
        log.info("=== CONTROLLER getAlbumImages chamado albumId={} ===", albumId);
        List<AlbumImageResponseDTO> images = albumImageService.getAlbumImages(albumId);
        log.info("=== CONTROLLER service retornou {} imagens albumId={} ===", images.size(), albumId);
        return ResponseEntity.ok(images);
    }
}