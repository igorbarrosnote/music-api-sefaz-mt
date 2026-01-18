package com.musicapi.controller;
import com.musicapi.dto.AlbumDTO;
import com.musicapi.dto.PageDTO;
import com.musicapi.service.AlbumService;

import lombok.RequiredArgsConstructor;
import org.springframework.web.bind.annotation.*;
@RestController
@RequestMapping("/api/v1/albums")
@RequiredArgsConstructor
public class AlbumController {
    private final AlbumService albumService;
    @GetMapping
    public PageDTO<AlbumDTO> getAlbums(
            @RequestParam(required = false) String title,
            @RequestParam(required = false) String artistName,
            @RequestParam(defaultValue = "0") int page,
            @RequestParam(defaultValue = "10") int size,
            @RequestParam(defaultValue = "title") String sortBy,
            @RequestParam(defaultValue = "asc") String sortDir) {
        return albumService.findAll(title, artistName, page, size, sortBy, sortDir);
    }
}