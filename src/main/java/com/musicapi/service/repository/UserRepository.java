package com.musicapi.service.repository;

import java.util.Optional;
import com.musicapi.entity.User;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

@Repository
public interface UserRepository extends JpaRepository<User, Long> {
    @Query("SELECT u FROM User u WHERE UPPER(u.username) LIKE UPPER(CONCAT('%', :username, '%'))")
    Page<User> findByUsernameContainingIgnoreCase(@Param("username") String username, Pageable pageable);

    Optional<User> findByUsername(String username);
}