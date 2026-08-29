package com.example.home.config;

import com.example.home.model.Hearing;
import com.example.home.model.Notification;
import com.example.home.repository.HearingRepository;
import com.example.home.repository.NotificationRepository;
import org.springframework.scheduling.annotation.Scheduled;
import org.springframework.stereotype.Component;

import java.time.LocalDate;
import java.time.LocalDateTime;
import java.time.temporal.ChronoUnit;

@Component
public class ReminderScheduler {
    private final HearingRepository hearingRepository;
    private final NotificationRepository notificationRepository;

    public ReminderScheduler(HearingRepository hearingRepository, NotificationRepository notificationRepository) {
        this.hearingRepository = hearingRepository;
        this.notificationRepository = notificationRepository;
    }

    @Scheduled(initialDelay = 1000, fixedDelay = 3600000)
    public void createHearingReminders() {
        LocalDate today = LocalDate.now();
        for (Hearing h : hearingRepository.findAll()) {
            if (h.getHearingDateTime() == null || h.getClientUsername() == null || h.getClientUsername().isBlank()) continue;
            long days = ChronoUnit.DAYS.between(today, h.getHearingDateTime().toLocalDate());
            if (days != 7 && days != 1) continue;
            String key = "HEARING:" + h.getId() + ":" + days;
            if (notificationRepository.existsByAlertKey(key)) continue;

            Notification n = new Notification();
            n.setClientUsername(h.getClientUsername());
            n.setRecipientUsername(h.getClientUsername());
            n.setRecipientRole("client");
            n.setSenderUsername("CourtSync");
            n.setImportant(true);
            n.setRead(false);
            n.setPopup(days == 1);
            n.setKind(days == 1 ? "HEARING_1_DAY" : "HEARING_7_DAY");
            n.setAlertKey(key);
            n.setCreatedAt(LocalDateTime.now());
            n.setMessage("Reminder: Your hearing for case " + h.getCaseNumber() + " is " +
                    (days == 7 ? "7 days" : "1 day") + " away on " + h.getHearingDateTime() +
                    ". Court: " + (h.getCourt() == null ? "-" : h.getCourt()) + ".");
            notificationRepository.save(n);
        }
    }
}
