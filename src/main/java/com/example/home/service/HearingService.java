package com.example.home.service;

import com.example.home.model.Hearing;
import java.util.List;

public interface HearingService {
    Hearing save(Hearing hearing);
    List<Hearing> findAll();
    List<Hearing> findByClientUsername(String username);
    Hearing findById(Long id);
    Hearing findLatestByCaseNumber(String caseNumber);
    void delete(Long id);
    long countUpcoming();
}
