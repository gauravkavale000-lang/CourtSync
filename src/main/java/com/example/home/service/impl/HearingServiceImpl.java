package com.example.home.service.impl;

import com.example.home.model.Hearing;
import com.example.home.repository.HearingRepository;
import com.example.home.service.HearingService;
import org.springframework.stereotype.Service;
import java.time.LocalDateTime;
import java.util.List;

@Service
public class HearingServiceImpl implements HearingService {
    private final HearingRepository repository;
    public HearingServiceImpl(HearingRepository repository) { this.repository = repository; }
    public Hearing save(Hearing hearing) { return repository.save(hearing); }
    public List<Hearing> findAll() { return repository.findAllByOrderByHearingDateTimeAsc(); }
    public List<Hearing> findByClientUsername(String username) {
        if (username == null || username.isBlank()) return java.util.Collections.emptyList();
        return repository.findByClientUsernameIgnoreCaseOrderByHearingDateTimeAsc(username);
    }
    public Hearing findById(Long id) { return repository.findById(id).orElse(null); }
    public Hearing findLatestByCaseNumber(String caseNumber) { return repository.findFirstByCaseNumberOrderByHearingDateTimeDesc(caseNumber); }
    public void delete(Long id) { repository.deleteById(id); }
    public long countUpcoming() { return repository.countByHearingDateTimeAfter(LocalDateTime.now()); }
}
