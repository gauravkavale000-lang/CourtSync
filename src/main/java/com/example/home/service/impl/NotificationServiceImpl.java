package com.example.home.service.impl;

import com.example.home.model.Notification;
import com.example.home.repository.NotificationRepository;
import com.example.home.service.NotificationService;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class NotificationServiceImpl implements NotificationService {

    private final NotificationRepository repository;

    public NotificationServiceImpl(NotificationRepository repository) {
        this.repository = repository;
    }

    @Override
    public Notification save(Notification notification) {
        if (notification == null) {
            throw new IllegalArgumentException("Notification cannot be null");
        }
        if (notification.getImportant() == null) notification.setImportant(false);
        if (notification.getPopup() == null) notification.setPopup(false);
        if (notification.getRead() == null) notification.setRead(false);
        if (notification.getCreatedAt() == null) {
            notification.setCreatedAt(java.time.LocalDateTime.now());
        }
        return repository.save(notification);
    }

    @Override
    public List<Notification> findByClientUsername(String username) {
        if (username == null || username.isBlank()) return List.of();
        return repository.findByClientUsernameOrRecipientUsernameOrderByCreatedAtDesc(username, username);
    }

    @Override
    public List<Notification> findByRecipientUsername(String username) {
        if (username == null || username.isBlank()) return List.of();
        return repository.findByRecipientUsernameOrderByCreatedAtDesc(username);
    }

    @Override
    public List<Notification> findBySenderUsername(String username) {
        if (username == null || username.isBlank()) return List.of();
        return repository.findBySenderUsernameOrderByCreatedAtDesc(username);
    }
}
