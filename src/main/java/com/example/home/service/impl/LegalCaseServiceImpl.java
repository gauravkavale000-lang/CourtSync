package com.example.home.service.impl;

import com.example.home.model.LegalCase;
import com.example.home.repository.LegalCaseRepository;
import com.example.home.service.LegalCaseService;
import org.springframework.stereotype.Service;
import java.util.List;

@Service
public class LegalCaseServiceImpl implements LegalCaseService {
    private final LegalCaseRepository repository;
    public LegalCaseServiceImpl(LegalCaseRepository repository) { this.repository = repository; }
    public LegalCase save(LegalCase legalCase) { return repository.save(legalCase); }
    public List<LegalCase> findAll() { return repository.findAllByOrderByIdDesc(); }
    public List<LegalCase> findByClientUsername(String username) { return repository.findByClientUsernameOrderByIdDesc(username); }
    public List<LegalCase> findRecent() { return repository.findTop5ByOrderByUpdatedAtDescIdDesc(); }
    public LegalCase findById(Long id) { return repository.findById(id).orElse(null); }
    public void delete(Long id) { repository.deleteById(id); }
    public long count() { return repository.count(); }
    public long countActive() { return repository.countByStatusIgnoreCase("Active"); }
    public long countPending() { return repository.countByStatusIgnoreCase("Pending"); }
    public long countClosed() { return repository.countByStatusIgnoreCase("Closed"); }
}
