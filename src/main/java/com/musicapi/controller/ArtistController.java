package com.musicapi.controller;

import com.musicapi.dto.ArtistDTO;
import com.musicapi.service.ArtistService;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.Parameter;
import io.swagger.v3.oas.annotations.tags.Tag;
import lombok.RequiredArgsConstructor;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

@RestController
@RequestMapping("/api/v1/artists")
@Tag(name = "Artists", description = "Gerencia artistas")
@RequiredArgsConstructor
public class ArtistController {

    private final ArtistService artistService;

    @GetMapping
    @Operation(summary = "Lista artistas")
    public Page<ArtistDTO> findAll(
            @Parameter(description = "Filtro por nome") @RequestParam(required = false) String name, // ← PRIMEIRO
                                                                                                     // (Swagger OK)
            Pageable pageable) { // ← SEGUNDO (Spring OK)
        return artistService.findAll(name, pageable);
    }

    @GetMapping("/{id}")
    @Operation(summary = "Busca artista por ID")
    public ResponseEntity<ArtistDTO> findById(@PathVariable @Parameter Long id) {
        ArtistDTO dto = artistService.findById(id);
        return dto != null ? ResponseEntity.ok(dto) : ResponseEntity.notFound().build();
    }

    @PostMapping
    @Operation(summary = "Cria novo artista")
    public ArtistDTO create(@RequestBody ArtistDTO artistDTO) {
        return artistService.create(artistDTO);
    }

    @PutMapping("/{id}")
    @Operation(summary = "Atualiza artista")
    public ResponseEntity<ArtistDTO> update(@PathVariable Long id, @RequestBody ArtistDTO artistDTO) {
        ArtistDTO updated = artistService.update(id, artistDTO);
        return updated != null ? ResponseEntity.ok(updated) : ResponseEntity.notFound().build();
    }

    @DeleteMapping("/{id}")
    @Operation(summary = "Remove artista")
    public ResponseEntity<Void> delete(@PathVariable Long id) {
        if (artistService.delete(id)) {
            return ResponseEntity.noContent().build();
        }
        return ResponseEntity.notFound().build();
    }
}