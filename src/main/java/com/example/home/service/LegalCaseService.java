package com.example.home.service;

import com.example.home.model.LegalCase;
import java.util.List;

public interface LegalCaseService {
    LegalCase save(LegalCase legalCase);
    List<LegalCase> findAll();
    List<LegalCase> findByClientUsername(String username);
    List<LegalCase> findRecent();
    LegalCase findById(Long id);
    void delete(Long id);
    long count();
    long countActive();
    long countPending();
    long countClosed();
}
