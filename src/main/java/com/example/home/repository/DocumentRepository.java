package com.example.home.repository;

import com.example.home.model.Document;
import org.springframework.data.jpa.repository.JpaRepository;
import java.util.List;

public interface DocumentRepository extends JpaRepository<Document, Long> {
    List<Document> findByClientUsernameOrderByUploadedAtDesc(String clientUsername);
    List<Document> findByClientUsernameAndCaseNumberOrderByUploadedAtDesc(String clientUsername, String caseNumber);
}
