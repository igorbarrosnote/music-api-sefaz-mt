package com.musicapi.service;

import com.musicapi.dto.PageDTO;
import com.musicapi.dto.UserDTO;
import com.musicapi.entity.User;
import com.musicapi.service.repository.UserRepository;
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
public class UserService {
    private final UserRepository userRepository;

    public PageDTO<UserDTO> findAll(String username, int page, int size, String sortBy, String sortDir) {
        Sort sort = sortDir.equalsIgnoreCase("desc") ? Sort.by(sortBy).descending() : Sort.by(sortBy).ascending();
        Pageable pageable = PageRequest.of(page, size, sort);
        Page<User> pageResult = (username != null && !username.isBlank())
                ? userRepository.findByUsernameContainingIgnoreCase(username, pageable)
                : userRepository.findAll(pageable);

        PageDTO<UserDTO> result = new PageDTO<>();
        result.setContent(pageResult.getContent().stream().map(this::toDTO).collect(Collectors.toList()));
        result.setPage(pageResult.getNumber());
        result.setSize(pageResult.getSize());
        result.setTotalElements(pageResult.getTotalElements());
        return result;
    }

    private UserDTO toDTO(User user) {
        UserDTO dto = new UserDTO();
        dto.setId(user.getId());
        dto.setUsername(user.getUsername());
        dto.setEmail(user.getEmail());
        dto.setRoles(user.getRoles());
        return dto;
    }
}