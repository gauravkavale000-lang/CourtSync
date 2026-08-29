package com.example.home.repository;

import com.example.home.model.Notification;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.List;

public interface NotificationRepository extends JpaRepository<Notification, Long> {

    // Supports both the old client_username records and the new canonical
    // recipient_username records, so existing notifications are not lost.
    List<Notification> findByClientUsernameOrRecipientUsernameOrderByCreatedAtDesc(
            String clientUsername, String recipientUsername);

    List<Notification> findByRecipientUsernameOrderByCreatedAtDesc(String recipientUsername);

    List<Notification> findBySenderUsernameOrderByCreatedAtDesc(String senderUsername);

    boolean existsByAlertKey(String alertKey);
}
