package com.example.home.service;

import org.springframework.beans.factory.annotation.Value;
import org.springframework.mail.SimpleMailMessage;
import org.springframework.mail.javamail.JavaMailSender;
import org.springframework.stereotype.Service;

@Service
public class PasswordResetMailService {

    private final JavaMailSender mailSender;

    @Value("${spring.mail.username:}")
    private String smtpLogin;

    @Value("${COURTSYNC_MAIL_FROM:${spring.mail.username:}}")
    private String from;

    public PasswordResetMailService(JavaMailSender mailSender) {
        this.mailSender = mailSender;
    }

    public void sendOtp(String to, String name, String otp) {
        SimpleMailMessage mail = new SimpleMailMessage();
        mail.setTo(to);
        if (from != null && !from.isBlank()) mail.setFrom(from);
        mail.setSubject("CourtSync Pro - Password Reset OTP");
        mail.setText("Hello " + (name == null || name.isBlank() ? "User" : name) + ",\n\n"
                + "Your CourtSync Pro password reset OTP is: " + otp + "\n\n"
                + "This OTP is valid for 10 minutes. Do not share it with anyone.\n\n"
                + "If you did not request a password reset, you can safely ignore this email.\n\n"
                + "CourtSync Pro");
        mailSender.send(mail);
    }
}
