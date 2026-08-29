package com.example.home.service.impl;

import com.example.home.model.Document;
import com.example.home.repository.DocumentRepository;
import com.example.home.service.DocumentService;
import org.springframework.stereotype.Service;
import java.util.List;

@Service
public class DocumentServiceImpl implements DocumentService {
    private final DocumentRepository repository;
    public DocumentServiceImpl(DocumentRepository repository) { this.repository = repository; }
    public Document save(Document document) { return repository.save(document); }
    public List<Document> findAll() { return repository.findAll(); }
    public List<Document> findByClientUsername(String username) { return repository.findByClientUsernameOrderByUploadedAtDesc(username); }
    public long count() { return repository.count(); }
    public void deleteById(Long id) { repository.deleteById(id); }
}
