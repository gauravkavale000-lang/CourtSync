package com.example.home.model;

import jakarta.persistence.*;
import java.time.LocalDateTime;

@Entity
@Table(name = "notification")
public class Notification {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(name = "client_username")
    private String clientUsername;

    @Column(name = "recipient_username")
    private String recipientUsername;

    @Column(name = "recipient_role")
    private String recipientRole;

    @Column(name = "sender_username")
    private String senderUsername;

    @Column(name = "message", length = 5000)
    private String message;

    @Column(name = "important")
    private Boolean important = Boolean.FALSE;

    @Column(name = "created_at")
    private LocalDateTime createdAt;

    @Column(name = "alert_key")
    private String alertKey;

    @Column(name = "kind")
    private String kind;

    @Column(name = "popup")
    private Boolean popup = Boolean.FALSE;

    // Database column is is_read. Boolean is intentional so legacy NULL rows
    // can be read safely before the startup migration normalizes them.
    @Column(name = "is_read")
    private Boolean read = Boolean.FALSE;

    public Notification() {
    }

    @PrePersist
    @PreUpdate
    private void normalizeBooleanFields() {
        if (important == null) important = Boolean.FALSE;
        if (popup == null) popup = Boolean.FALSE;
        if (read == null) read = Boolean.FALSE;
    }

    public Long getId() { return id; }
    public void setId(Long id) { this.id = id; }

    public String getClientUsername() { return clientUsername; }
    public void setClientUsername(String clientUsername) { this.clientUsername = clientUsername; }

    public String getRecipientUsername() { return recipientUsername; }
    public void setRecipientUsername(String recipientUsername) { this.recipientUsername = recipientUsername; }

    public String getRecipientRole() { return recipientRole; }
    public void setRecipientRole(String recipientRole) { this.recipientRole = recipientRole; }

    public String getSenderUsername() { return senderUsername; }
    public void setSenderUsername(String senderUsername) { this.senderUsername = senderUsername; }

    public String getMessage() { return message; }
    public void setMessage(String message) { this.message = message; }

    public Boolean getImportant() { return Boolean.TRUE.equals(important); }
    public void setImportant(Boolean important) { this.important = Boolean.TRUE.equals(important); }

    public LocalDateTime getCreatedAt() { return createdAt; }
    public void setCreatedAt(LocalDateTime createdAt) { this.createdAt = createdAt; }

    public String getAlertKey() { return alertKey; }
    public void setAlertKey(String alertKey) { this.alertKey = alertKey; }

    public String getKind() { return kind; }
    public void setKind(String kind) { this.kind = kind; }

    public Boolean getPopup() { return Boolean.TRUE.equals(popup); }
    public void setPopup(Boolean popup) { this.popup = Boolean.TRUE.equals(popup); }

    public Boolean getRead() { return Boolean.TRUE.equals(read); }
    public void setRead(Boolean read) { this.read = Boolean.TRUE.equals(read); }
}
