package com.example.home.config;

import com.example.home.model.Client;
import com.example.home.model.Hearing;
import com.example.home.model.LegalCase;
import com.example.home.service.ClientService;
import com.example.home.service.HearingService;
import com.example.home.service.LegalCaseService;
import org.springframework.boot.context.event.ApplicationReadyEvent;
import org.springframework.context.event.EventListener;
import org.springframework.stereotype.Component;

import java.util.List;

/**
 * Repairs deterministic empty/legacy values without inventing user data.
 * Existing rows are updated only when a value can be derived from another
 * trusted CourtSync record.
 */
@Component
public class DataConsistencyFixer {
    private final ClientService clientService;
    private final LegalCaseService legalCaseService;
    private final HearingService hearingService;

    public DataConsistencyFixer(ClientService clientService,
                                LegalCaseService legalCaseService,
                                HearingService hearingService) {
        this.clientService = clientService;
        this.legalCaseService = legalCaseService;
        this.hearingService = hearingService;
    }

    @EventListener(ApplicationReadyEvent.class)
    public void repairExistingData() {
        repairClients();
        repairCases();
        repairHearings();
    }

    private void repairClients() {
        List<Client> clients = clientService.getAllClients();
        for (Client c : clients) {
            boolean changed = false;
            if (isBlank(c.getRole())) {
                c.setRole("client");
                changed = true;
            }
            // A username is the canonical relationship key. Do not invent
            // names/emails/phones if they were never stored.
            if (changed) clientService.saveClient(c);
        }
    }

    private void repairCases() {
        List<LegalCase> cases = legalCaseService.findAll();
        for (LegalCase c : cases) {
            if (isBlank(c.getClientName()) && !isBlank(c.getClientUsername())) {
                Client client = clientService.findByUsername(c.getClientUsername().trim());
                if (client != null) {
                    String name = fullName(client.getFirstName(), client.getLastName());
                    if (!name.isBlank()) {
                        c.setClientName(name);
                        legalCaseService.save(c);
                    }
                }
            }
        }
    }

    private void repairHearings() {
        List<Hearing> hearings = hearingService.findAll();
        for (Hearing h : hearings) {
            boolean changed = false;

            if (isBlank(h.getClientUsername()) && !isBlank(h.getCaseNumber())) {
                LegalCase c = findCase(h.getCaseNumber());
                if (c != null && !isBlank(c.getClientUsername())) {
                    h.setClientUsername(c.getClientUsername().trim());
                    changed = true;
                }
            }

            if (isBlank(h.getClientName()) && !isBlank(h.getClientUsername())) {
                Client client = clientService.findByUsername(h.getClientUsername().trim());
                if (client != null) {
                    String name = fullName(client.getFirstName(), client.getLastName());
                    if (!name.isBlank()) {
                        h.setClientName(name);
                        changed = true;
                    }
                }
            }

            if (!isBlank(h.getCaseNumber())) {
                LegalCase c = findCase(h.getCaseNumber());
                if (c != null) {
                    if (isBlank(h.getCourt()) && !isBlank(c.getCourt())) {
                        h.setCourt(c.getCourt());
                        changed = true;
                    }
                    if (isBlank(h.getStatus()) && !isBlank(c.getStatus())) {
                        h.setStatus(c.getStatus());
                        changed = true;
                    }
                }
            }

            if (h.getHearingDateTime() == null && !isBlank(h.getHearingDate()) && !isBlank(h.getHearingTime())) {
                try {
                    java.time.LocalDate d = java.time.LocalDate.parse(h.getHearingDate().trim());
                    java.time.LocalTime t = java.time.LocalTime.parse(h.getHearingTime().trim());
                    h.setHearingDateTime(java.time.LocalDateTime.of(d, t));
                    changed = true;
                } catch (RuntimeException ignored) {
                    // Keep the original values if a legacy row has an invalid date/time.
                }
            }

            if (h.getHearingDateTime() != null) {
                if (isBlank(h.getHearingDate())) {
                    h.setHearingDate(h.getHearingDateTime().toLocalDate().toString());
                    changed = true;
                }
                if (isBlank(h.getHearingTime())) {
                    h.setHearingTime(h.getHearingDateTime().toLocalTime().toString());
                    changed = true;
                }
            }
            if (isBlank(h.getHearingType())) {
                h.setHearingType("Hearing");
                changed = true;
            }
            if (h.getStatus() == null) {
                h.setStatus("Scheduled");
                changed = true;
            }
            if (changed) hearingService.save(h);
        }
    }

    private LegalCase findCase(String caseNumber) {
        if (isBlank(caseNumber)) return null;
        for (LegalCase c : legalCaseService.findAll()) {
            if (c.getCaseNumber() != null && c.getCaseNumber().trim().equalsIgnoreCase(caseNumber.trim())) {
                return c;
            }
        }
        return null;
    }

    private static String fullName(String first, String last) {
        return ((first == null ? "" : first) + " " + (last == null ? "" : last)).trim();
    }

    private static boolean isBlank(String value) {
        return value == null || value.trim().isEmpty();
    }
}
