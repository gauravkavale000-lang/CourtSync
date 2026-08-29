package com.example.home.repository;

import com.example.home.model.LegalCase;
import org.springframework.data.jpa.repository.JpaRepository;
import java.util.List;
import java.util.Optional;

public interface LegalCaseRepository extends JpaRepository<LegalCase, Long> {
    List<LegalCase> findAllByOrderByIdDesc();
    List<LegalCase> findTop5ByOrderByUpdatedAtDescIdDesc();
    List<LegalCase> findByClientUsernameOrderByIdDesc(String clientUsername);
    long countByStatusIgnoreCase(String status);
    Optional<LegalCase> findByCaseNumber(String caseNumber);
}
