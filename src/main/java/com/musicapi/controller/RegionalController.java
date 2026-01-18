package com.musicapi.controller;

import com.musicapi.dto.PageDTO;
import com.musicapi.dto.RegionalDTO;
import com.musicapi.service.RegionalService;

import lombok.RequiredArgsConstructor;
import org.springframework.web.bind.annotation.*;

@RestController
@RequestMapping("/api/v1/regionais")
@RequiredArgsConstructor
public class RegionalController {
    
    private final RegionalService regionalService;

    @GetMapping
    public PageDTO<RegionalDTO> findAll(
            @RequestParam(required = false) String name,
            @RequestParam(defaultValue = "0") int page,
            @RequestParam(defaultValue = "5") int size,
            @RequestParam(defaultValue = "id") String sortBy,
            @RequestParam(defaultValue = "asc") String sortDir) {
        return regionalService.findAll(name, page, size, sortBy, sortDir);
    }
}