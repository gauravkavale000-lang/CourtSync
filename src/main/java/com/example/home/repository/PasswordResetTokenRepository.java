package com.example.home.repository;

import com.example.home.model.PasswordResetToken;
import org.springframework.data.jpa.repository.JpaRepository;
import java.util.Optional;

public interface PasswordResetTokenRepository extends JpaRepository<PasswordResetToken, Long> {
    Optional<PasswordResetToken> findTopByUsernameAndRoleOrderByCreatedAtDesc(String username, String role);
    void deleteByUsernameAndRole(String username, String role);
}
