package com.musicapi.service;

import com.musicapi.dto.AlbumDTO;
import com.musicapi.dto.PageDTO;
import com.musicapi.entity.Album;
import com.musicapi.service.repository.AlbumRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.PageRequest;
import org.springframework.data.domain.Pageable;
import org.springframework.data.domain.Sort;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.stream.Collectors;

@Service
@RequiredArgsConstructor
@Transactional(readOnly = true)
public class AlbumService {
    private final AlbumRepository albumRepository;

    public PageDTO<AlbumDTO> findAll(String title, String artistName, int page, int size, String sortBy, String sortDir) {
        Sort sort = sortDir.equalsIgnoreCase("desc") ? Sort.by(sortBy).descending() : Sort.by(sortBy).ascending();
        Pageable pageable = PageRequest.of(page, size, sort);
        Page<Album> albumPage = (title != null && !title.isBlank()) ? 
            albumRepository.findByTitleContainingIgnoreCase(title, pageable) :
            (artistName != null && !artistName.isBlank()) ?
            albumRepository.findByArtistsNameContainingIgnoreCase(artistName, pageable) :
            albumRepository.findAll(pageable);
        
        PageDTO<AlbumDTO> result = new PageDTO<>();
        result.setContent(albumPage.getContent().stream().map(this::toDTO).collect(Collectors.toList()));
        result.setPage(albumPage.getNumber());
        result.setSize(albumPage.getSize());
        result.setTotalElements(albumPage.getTotalElements());
        return result;
    }
    
    public AlbumDTO findById(Long id) {
        return albumRepository.findById(id).map(this::toDTO).orElse(null);
    }

    @Transactional
    public AlbumDTO save(Album album) {
        return toDTO(albumRepository.save(album));
    }

    @Transactional
    public AlbumDTO update(Long id, Album updatedAlbum) {
        return albumRepository.findById(id).map(album -> {
            album.setTitle(updatedAlbum.getTitle());
            album.setReleaseYear(updatedAlbum.getReleaseYear());
            album.setGenre(updatedAlbum.getGenre());
            // Atualiza artistas se fornecidos
            if (updatedAlbum.getArtists() != null) {
                album.getArtists().clear();
                album.getArtists().addAll(updatedAlbum.getArtists());
            }
            return toDTO(albumRepository.save(album));
        }).orElse(null);
    }

    @Transactional
    public boolean deleteById(Long id) {
        if (albumRepository.existsById(id)) {
            albumRepository.deleteById(id);
            return true;
        }
        return false;
    }
    
    private AlbumDTO toDTO(Album album) {
        AlbumDTO dto = new AlbumDTO();
        dto.setId(album.getId());
        dto.setTitle(album.getTitle());
        dto.setReleaseYear(album.getReleaseYear());
        dto.setGenre(album.getGenre());
        dto.setArtistNames(album.getArtists().stream()
            .map(artist -> artist.getName())
            .collect(Collectors.toSet()));
        return dto;
    }
}