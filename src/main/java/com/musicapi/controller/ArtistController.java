package com.musicapi.controller;

import com.musicapi.dto.ArtistDTO;
import com.musicapi.service.ArtistService;

import lombok.RequiredArgsConstructor;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

@RestController
@RequestMapping("/api/v1/artists")
@RequiredArgsConstructor
public class ArtistController {

    private final ArtistService artistService;

    @GetMapping
    public Page<ArtistDTO> findAll( // ← ArtistDTO genérico
            @RequestParam(required = false) String name,
            Pageable pageable) {
        return artistService.findAll(name, pageable);
    }
}