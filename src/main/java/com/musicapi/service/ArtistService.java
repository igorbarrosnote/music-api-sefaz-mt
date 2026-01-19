package com.musicapi.service;

import com.musicapi.dto.ArtistDTO;
import com.musicapi.entity.Artist;
import com.musicapi.entity.Artist.ArtistType;
import com.musicapi.service.repository.ArtistRepository;

import lombok.RequiredArgsConstructor;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.stereotype.Service;

import java.time.LocalDateTime;
import java.util.Optional;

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

    public ArtistDTO findById(Long id) {
        Optional<Artist> artist = artistRepository.findById(id);
        return artist.map(this::toDTO).orElse(null);
    }

    public ArtistDTO create(ArtistDTO dto) {
        Artist artist = new Artist();
        artist.setName(dto.getName());
        artist.setArtistType(ArtistType.valueOf(dto.getArtistType()));
        artist = artistRepository.save(artist);
        return toDTO(artist);
    }

    public ArtistDTO update(Long id, ArtistDTO dto) {
        if (dto.getName() == null || dto.getName().isBlank() || dto.getArtistType() == null) {
            return null;
        }
        Optional<Artist> optionalArtist = artistRepository.findById(id);
        if (optionalArtist.isPresent()) {
            Artist artist = optionalArtist.get();
            artist.setName(dto.getName());
            artist.setArtistType(ArtistType.valueOf(dto.getArtistType()));
            artist.setUpdatedAt(LocalDateTime.now());
            artist = artistRepository.save(artist);
            return toDTO(artist);
        }
        return null;
    }

    public boolean delete(Long id) {
        if (artistRepository.existsById(id)) {
            artistRepository.deleteById(id);
            return true;
        }
        return false;
    }

    private ArtistDTO toDTO(Artist artist) {
        if (artist == null) {
            return null;
        }
        ArtistDTO dto = new ArtistDTO();
        dto.setId(artist.getId());
        dto.setName(artist.getName());
        dto.setArtistType(artist.getArtistType() != null ? artist.getArtistType().name() : null);
        return dto;
    }
}