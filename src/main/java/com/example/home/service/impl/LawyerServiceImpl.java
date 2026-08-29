package com.example.home.service.impl;

import com.example.home.model.Lawyer;
import com.example.home.repository.LawyerRepository;
import com.example.home.service.LawyerService;
import org.springframework.stereotype.Service;
import java.util.List;

@Service
public class LawyerServiceImpl implements LawyerService {
    private final LawyerRepository lawyerRepository;
    public LawyerServiceImpl(LawyerRepository lawyerRepository) { this.lawyerRepository = lawyerRepository; }

    @Override
    public Lawyer saveLawyer(Lawyer lawyer) { return lawyerRepository.save(lawyer); }

    @Override
    public Lawyer login(String username, String password) {
        return lawyerRepository.findByUsernameAndPassword(username, password).orElse(null);
    }

    @Override
    public Lawyer findByUsername(String username) {
        return lawyerRepository.findByUsername(username).orElse(null);
    }

    @Override
    public Lawyer findByEmail(String email) {
        return lawyerRepository.findByEmail(email).orElse(null);
    }

    @Override
    public Lawyer findById(Long id) {
        return lawyerRepository.findById(id).orElse(null);
    }

    @Override
    public List<Lawyer> findAll() { return lawyerRepository.findAll(); }
}
