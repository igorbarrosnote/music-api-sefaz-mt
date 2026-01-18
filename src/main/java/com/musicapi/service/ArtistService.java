package com.musicapi.service;
import com.musicapi.dto.ArtistDTO;
import com.musicapi.dto.PageDTO;
import com.musicapi.entity.Artist;
import com.musicapi.service.repository.ArtistRepository;

import lombok.RequiredArgsConstructor;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.PageRequest;
import org.springframework.data.domain.Pageable;
import org.springframework.data.domain.Sort;
import org.springframework.stereotype.Service;
import java.util.stream.Collectors;

@Service
@RequiredArgsConstructor
public class ArtistService {
    private final ArtistRepository artistRepository;

    public Page<ArtistDTO> findAll(String name, Pageable pageable) {
    Page<Artist> page = name == null || name.isBlank() 
        ? artistRepository.findAll(pageable)
        : artistRepository.findByNameContainingIgnoreCase(name, pageable);
    return page.map(this::toDTO);
}

    private ArtistDTO toDTO(Artist artist) {
    if (artist == null) {
        return null;
    }
    ArtistDTO dto = new ArtistDTO();
    dto.setId(artist.getId());
    dto.setName(artist.getName());
    dto.setArtistType(artist.getArtistType().name());
    return dto;
}
}