package com.example.home.service;

import com.example.home.model.Lawyer;
import java.util.List;

public interface LawyerService {
    Lawyer saveLawyer(Lawyer lawyer);
    Lawyer login(String username, String password);
    Lawyer findByUsername(String username);
    Lawyer findByEmail(String email);
    Lawyer findById(Long id);
    List<Lawyer> findAll();
}
