package com.example.home.service;

import org.springframework.stereotype.Service;

import java.net.URI;
import java.net.http.HttpClient;
import java.net.http.HttpRequest;
import java.net.http.HttpResponse;
import java.nio.charset.StandardCharsets;
import java.util.Base64;

/**
 * Optional SMS delivery for password-reset OTPs.
 * Configure the Twilio environment variables to enable it:
 * COURTSYNC_TWILIO_ACCOUNT_SID, COURTSYNC_TWILIO_AUTH_TOKEN,
 * COURTSYNC_TWILIO_FROM.
 */
@Service
public class PasswordResetSmsService {

    private final HttpClient httpClient = HttpClient.newHttpClient();

    public boolean isConfigured() {
        return value("COURTSYNC_TWILIO_ACCOUNT_SID") != null
                && value("COURTSYNC_TWILIO_AUTH_TOKEN") != null
                && value("COURTSYNC_TWILIO_FROM") != null;
    }

    public boolean sendOtp(String to, String name, String otp) {
        if (!isConfigured() || to == null || to.isBlank()) return false;

        String sid = value("COURTSYNC_TWILIO_ACCOUNT_SID");
        String token = value("COURTSYNC_TWILIO_AUTH_TOKEN");
        String from = value("COURTSYNC_TWILIO_FROM");

        String phone = normalizePhone(to);
        if (phone == null) return false;

        String body = "Hello " + (name == null || name.isBlank() ? "User" : name)
                + ", your CourtSync Pro password reset OTP is " + otp
                + ". It is valid for 10 minutes.";

        String form = "To=" + encode(phone)
                + "&From=" + encode(from)
                + "&Body=" + encode(body);

        String auth = Base64.getEncoder().encodeToString(
                (sid + ":" + token).getBytes(StandardCharsets.UTF_8));

        try {
            HttpRequest request = HttpRequest.newBuilder()
                    .uri(URI.create("https://api.twilio.com/2010-04-01/Accounts/" + sid + "/Messages.json"))
                    .header("Authorization", "Basic " + auth)
                    .header("Content-Type", "application/x-www-form-urlencoded")
                    .POST(HttpRequest.BodyPublishers.ofString(form))
                    .build();

            HttpResponse<String> response = httpClient.send(request, HttpResponse.BodyHandlers.ofString());
            return response.statusCode() >= 200 && response.statusCode() < 300;
        } catch (Exception ex) {
            return false;
        }
    }

    public String maskPhone(String phone) {
        String normalized = normalizePhone(phone);
        if (normalized == null) return "your registered mobile number";
        String digits = normalized.replaceAll("\\D", "");
        if (digits.length() <= 4) return "****";
        return "******" + digits.substring(digits.length() - 4);
    }

    private String normalizePhone(String phone) {
        String digits = phone == null ? "" : phone.replaceAll("\\D", "");
        if (digits.length() == 10) return "+91" + digits;
        if (digits.length() == 12 && digits.startsWith("91")) return "+" + digits;
        if (phone != null && phone.trim().startsWith("+")) return "+" + digits;
        return null;
    }

    private String value(String key) {
        String value = System.getenv(key);
        return value == null || value.isBlank() ? null : value.trim();
    }

    private String encode(String value) {
        return java.net.URLEncoder.encode(value, StandardCharsets.UTF_8);
    }
}
