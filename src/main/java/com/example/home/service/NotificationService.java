package com.example.home.service;

import com.example.home.model.Notification;

import java.util.List;

public interface NotificationService {
    Notification save(Notification notification);
    List<Notification> findByClientUsername(String username);
    List<Notification> findByRecipientUsername(String username);
    List<Notification> findBySenderUsername(String username);
}
