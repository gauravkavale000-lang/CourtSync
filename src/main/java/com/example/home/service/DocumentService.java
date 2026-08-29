package com.example.home.service;

import com.example.home.model.Document;
import java.util.List;

public interface DocumentService {
    Document save(Document document);
    List<Document> findAll();
    List<Document> findByClientUsername(String username);
    long count();
    void deleteById(Long id);
}
