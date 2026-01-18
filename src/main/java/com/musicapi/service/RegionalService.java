package com.musicapi.service;

import com.musicapi.dto.PageDTO;
import com.musicapi.dto.RegionalDTO;
import com.musicapi.entity.Regional;
import com.musicapi.service.repository.RegionalRepository;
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
public class RegionalService {
    private final RegionalRepository regionalRepository;

    public PageDTO<RegionalDTO> findAll(String name, int page, int size, String sortBy, String sortDir) {
        Sort sort = sortDir.equalsIgnoreCase("desc") ? Sort.by(sortBy).descending() : Sort.by(sortBy).ascending();
        Pageable pageable = PageRequest.of(page, size, sort);
        Page<Regional> pageResult = (name != null && !name.isBlank()) ?
            regionalRepository.findByNameContainingIgnoreCase(name, pageable) :
            regionalRepository.findAll(pageable);

        PageDTO<RegionalDTO> result = new PageDTO<>();
        result.setContent(pageResult.getContent().stream().map(this::toDTO).collect(Collectors.toList()));
        result.setPage(pageResult.getNumber());
        result.setSize(pageResult.getSize());
        result.setTotalElements(pageResult.getTotalElements());
        return result;
    }

    private RegionalDTO toDTO(Regional regional) {
        RegionalDTO dto = new RegionalDTO();
        dto.setId(regional.getId());
        dto.setName(regional.getName());
        // Adicione outros campos conforme Regional entity
        return dto;
    }
}