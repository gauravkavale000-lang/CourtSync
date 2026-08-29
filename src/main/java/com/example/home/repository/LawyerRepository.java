package com.example.home.repository;

import com.example.home.model.Lawyer;
import org.springframework.data.jpa.repository.JpaRepository;
import java.util.Optional;

public interface LawyerRepository extends JpaRepository<Lawyer, Long> {
    Optional<Lawyer> findByUsernameAndPassword(String username, String password);
    Optional<Lawyer> findByUsername(String username);
    Optional<Lawyer> findByEmail(String email);
}
