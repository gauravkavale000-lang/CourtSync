
        package com.example.home.controller;

import com.example.home.model.Client;
import com.example.home.model.Hearing;
import com.example.home.model.Lawyer;
import com.example.home.model.LegalCase;
import com.example.home.model.Document;
import com.example.home.model.Notification;
import com.example.home.model.PasswordResetToken;
import com.example.home.service.ClientService;
import com.example.home.service.DocumentService;
import com.example.home.service.HearingService;
import com.example.home.service.LawyerService;
import com.example.home.service.LegalCaseService;
import com.example.home.service.NotificationService;
import com.example.home.service.PasswordResetMailService;
import com.example.home.service.PasswordResetSmsService;
import com.example.home.repository.PasswordResetTokenRepository;
import jakarta.servlet.http.HttpSession;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.core.io.FileSystemResource;
import org.springframework.core.io.Resource;
import org.springframework.http.HttpHeaders;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Controller;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.ui.Model;
import org.springframework.util.StringUtils;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.multipart.MultipartFile;

import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.time.LocalDate;
import java.time.LocalDateTime;
import java.time.LocalTime;
import java.time.Period;
import java.util.regex.Matcher;
import java.util.regex.Pattern;
import java.util.UUID;
import java.util.Base64;
import java.util.List;
import java.util.Map;
import java.util.HashMap;
import java.util.LinkedHashMap;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;

@Controller
public class home_controller {

    private final ClientService clientService;
    private final LawyerService lawyerService;
    private final LegalCaseService legalCaseService;
    private final HearingService hearingService;
    private final DocumentService documentService;
    private final NotificationService notificationService;
    private final PasswordResetTokenRepository passwordResetTokenRepository;
    private final PasswordResetMailService passwordResetMailService;
    private final PasswordResetSmsService passwordResetSmsService;

    @Value("${app.upload-dir:uploads}")
    private String uploadDir;

    public home_controller(ClientService clientService,
                           LawyerService lawyerService,
                           LegalCaseService legalCaseService,
                           HearingService hearingService,
                           DocumentService documentService,
                           NotificationService notificationService,
                           PasswordResetTokenRepository passwordResetTokenRepository,
                           PasswordResetMailService passwordResetMailService,
                           PasswordResetSmsService passwordResetSmsService) {
        this.clientService = clientService;
        this.lawyerService = lawyerService;
        this.legalCaseService = legalCaseService;
        this.hearingService = hearingService;
        this.documentService = documentService;
        this.notificationService = notificationService;
        this.passwordResetTokenRepository = passwordResetTokenRepository;
        this.passwordResetMailService = passwordResetMailService;
        this.passwordResetSmsService = passwordResetSmsService;
    }

    @ModelAttribute("footerLawyer")
    public Lawyer footerLawyer(HttpSession session) {
        Object loggedLawyer = session.getAttribute("loggedInLawyer");
        if (loggedLawyer instanceof Lawyer lawyer) {
            return lawyerService.findByUsername(lawyer.getUsername());
        }
        Object loggedClient = session.getAttribute("loggedInClient");
        if (loggedClient instanceof Client client) {
            return findLawyerForClient(client);
        }
        // Public/home pages: use the current DB lawyer record so profile updates
        // (especially phone number) are reflected in the footer without hardcoding.
        List<Lawyer> lawyers = lawyerService.findAll();
        return lawyers.isEmpty() ? null : lawyers.get(0);
    }

    @GetMapping({"/", "/home"})
    public String home(Model model) {
        long actualCases = legalCaseService.count();
        long actualClients = (long) clientService.getAllClients().size();

        // Home page stats: keep the requested public minimums, then continue
        // counting upward when the real database count goes above them.
        model.addAttribute("caseCount", Math.max(500L, actualCases));
        model.addAttribute("clientCount", Math.max(1000L, actualClients));
        return "home";
    }

    @GetMapping("/Addacc")
    public String addacc() { return "Addacc"; }

    @Transactional
    @PostMapping("/create-account")
    public String createAccount(@RequestParam String role,
                                @RequestParam String firstName,
                                @RequestParam String lastName,
                                @RequestParam String username,
                                @RequestParam String email,
                                @RequestParam String phone,
                                @RequestParam(required = false, defaultValue = "") String dateOfBirth,
                                @RequestParam(required = false, defaultValue = "") String address,
                                @RequestParam String password,
                                @RequestParam(required = false, defaultValue = "") String passkey) {

        String cleanUsername = username == null ? "" : username.trim();
        if (cleanUsername.isBlank() || isUsernameTaken(cleanUsername)) {
            return "redirect:/Addacc?error=username";
        }

        // CourtSync uses one Lawyer/Admin account. Multiple client accounts are allowed.
        // Do not block additional clients.
        if ("client".equalsIgnoreCase(role)) {
            Client client = new Client();
            client.setFirstName(firstName);
            client.setLastName(lastName);
            client.setUsername(cleanUsername);
            client.setEmail(email);
            client.setPhone(phone);
            client.setDateOfBirth(dateOfBirth);
            client.setAddress(address);
            client.setPassword(password);
            client.setPasskey(passkey == null ? "" : passkey.trim());
            client.setRole("client");
            Lawyer assigned = null;
            List<Lawyer> lawyers = lawyerService.findAll();
            if (!lawyers.isEmpty()) assigned = lawyers.get(0);
            if (assigned != null) client.setLawyerUsername(assigned.getUsername());
            clientService.saveClient(client);
            return "redirect:/loginr?created=true";
        }

        if ("lawyer".equalsIgnoreCase(role)) {
            // ONE and only ONE Lawyer account is allowed.
            if (!lawyerService.findAll().isEmpty()) {
                return "redirect:/Addacc?error=lawyerExists";
            }

            Lawyer lawyer = new Lawyer();
            lawyer.setFirstName(firstName == null ? "" : firstName.trim());
            lawyer.setLastName(lastName == null ? "" : lastName.trim());
            lawyer.setUsername(cleanUsername);
            lawyer.setEmail(email == null ? "" : email.trim());
            lawyer.setPhone(phone == null ? "" : phone.trim());
            lawyer.setDateOfBirth(dateOfBirth == null ? "" : dateOfBirth.trim());
            lawyer.setPassword(password == null ? "" : password);
            lawyer.setPasskey(passkey == null ? "" : passkey.trim());

            // This is the SAME account that must be used for Lawyer login.
            // saveLawyer persists the submitted username/password/details in the lawyer table.
            lawyerService.saveLawyer(lawyer);

            // Verify that the saved account can be found immediately by username.
            if (lawyerService.findByUsername(cleanUsername) == null) {
                return "redirect:/Addacc?error=saveFailed";
            }

            return "redirect:/loginr?created=true";
        }

        return "redirect:/Addacc?error=role";
    }

    private boolean isUsernameTaken(String username) {
        String candidate = username == null ? "" : username.trim();
        if (candidate.isBlank()) return true;
        for (Client c : clientService.getAllClients()) {
            if (c.getUsername() != null && c.getUsername().trim().equalsIgnoreCase(candidate)) return true;
        }
        for (Lawyer l : lawyerService.findAll()) {
            if (l.getUsername() != null && l.getUsername().trim().equalsIgnoreCase(candidate)) return true;
        }
        return false;
    }

    @GetMapping("/loginr")
    public String loginPage() { return "loginr"; }

    @PostMapping("/loginr")
    public String login(@RequestParam String username,
                        @RequestParam String password,
                        @RequestParam String role,
                        HttpSession session) {
        return doLogin(username, password, role, session);
    }

    @GetMapping("/logout")
    public String logout(HttpSession session) {
        session.invalidate();
        return "redirect:/loginr?logout=true";
    }

    @PostMapping("/login")
    public String loginPost(@RequestParam String username,
                            @RequestParam String password,
                            @RequestParam String role,
                            HttpSession session) {
        return doLogin(username, password, role, session);
    }

    private String doLogin(String username, String password, String role, HttpSession session) {
        session.removeAttribute("loggedInClient");
        session.removeAttribute("loggedInLawyer");
        session.removeAttribute("role");
        if ("client".equalsIgnoreCase(role)) {
            Client client = clientService.login(username, password);
            if (client != null) {
                if (client.getLawyerUsername() == null || client.getLawyerUsername().isBlank()) {
                    List<Lawyer> lawyers = lawyerService.findAll();
                    if (!lawyers.isEmpty()) {
                        client.setLawyerUsername(lawyers.get(0).getUsername());
                        clientService.saveClient(client);
                    }
                }
                session.setAttribute("loggedInClient", client);
                session.setAttribute("role", "client");
                return "redirect:/clientdashr";
            }
        } else if ("lawyer".equalsIgnoreCase(role)) {
            // Login must authenticate against the ONE stored Lawyer account.
            Lawyer lawyer = lawyerService.login(username == null ? "" : username.trim(), password);
            if (lawyer != null) {
                // Use the current persisted row, including latest profile changes.
                Lawyer freshLawyer = lawyerService.findByUsername(lawyer.getUsername());
                if (freshLawyer != null) lawyer = freshLawyer;
                session.setAttribute("loggedInLawyer", lawyer);
                // Keep "admin" internally because all existing admin/lawyer pages use this session role.
                session.setAttribute("role", "admin");
                return "redirect:/admindashr";
            }
        }
        return "redirect:/loginr?error=true";
    }

    /* ================= ADMIN ================= */

    @GetMapping("/admindashr")
    public String adminDashboard(Model model, HttpSession session) {
        Lawyer lawyer = (Lawyer) session.getAttribute("loggedInLawyer");
        if (lawyer == null) return "redirect:/loginr";
        model.addAttribute("lawyer", lawyer);
        model.addAttribute("clients", clientService.getAllClients());
        model.addAttribute("lawyers", lawyerService.findAll());
        model.addAttribute("activeCases", legalCaseService.countActive());
        model.addAttribute("totalCases", legalCaseService.count());
        model.addAttribute("totalClients", clientService.getAllClients().size());
        model.addAttribute("upcomingHearings", hearingService.countUpcoming());
        model.addAttribute("totalDocuments", documentService.count());
        model.addAttribute("recentCases", legalCaseService.findRecent().stream().peek(this::fillClientName).toList());
        model.addAttribute("recentHearings", hearingService.findAll().stream().limit(5).toList());
        return "admindashr";
    }

    /** Fill client name for old cases that were saved before clientName was stored. */
    private void fillClientName(LegalCase legalCase) {
        if (legalCase.getClientName() == null || legalCase.getClientName().isBlank()) {
            String username = legalCase.getClientUsername();
            if (username != null && !username.isBlank()) {
                Client client = clientService.findByUsername(username);
                if (client != null) {
                    String fullName = ((client.getFirstName() == null ? "" : client.getFirstName()) + " "
                            + (client.getLastName() == null ? "" : client.getLastName())).trim();
                    legalCase.setClientName(fullName.isBlank() ? username : fullName);
                } else {
                    legalCase.setClientName(username);
                }
            }
        }
    }

    @GetMapping("/admincasesr")
    public String adminCases(Model model, HttpSession session) {
        if (session.getAttribute("loggedInLawyer") == null) return "redirect:/loginr";
        model.addAttribute("lawyer", session.getAttribute("loggedInLawyer"));
        model.addAttribute("clients", clientService.getAllClients());
        List<LegalCase> adminCases = legalCaseService.findAll().stream().peek(this::fillClientName).toList();
        model.addAttribute("cases", adminCases);
        Map<String, String> caseHearingTimes = new HashMap<>();
        for (LegalCase lc : adminCases) {
            if (lc.getCaseNumber() == null || lc.getCaseNumber().isBlank()) continue;
            Hearing h = hearingService.findLatestByCaseNumber(lc.getCaseNumber());
            if (h != null && h.getHearingDateTime() != null) {
                caseHearingTimes.put(lc.getCaseNumber(), h.getHearingDateTime().toLocalTime().format(java.time.format.DateTimeFormatter.ofPattern("HH:mm")));
            }
        }
        model.addAttribute("caseHearingTimes", caseHearingTimes);
        model.addAttribute("totalCases", legalCaseService.count());
        model.addAttribute("activeCases", legalCaseService.countActive());
        model.addAttribute("pendingCases", legalCaseService.countPending());
        model.addAttribute("closedCases", legalCaseService.countClosed());
        return "admincasesr";
    }

    @GetMapping("/addnewcases")
    public String addNewCases(Model model, HttpSession session) {
        Lawyer lawyer = (Lawyer) session.getAttribute("loggedInLawyer");
        if (lawyer == null) return "redirect:/loginr";
        model.addAttribute("lawyer", lawyer);
        model.addAttribute("clients", clientService.getAllClients());
        return "addnewcases";
    }

    @PostMapping("/admincase/save")
    public String saveCase(@RequestParam String caseNumber,
                           @RequestParam String title,
                           @RequestParam String clientUsername,
                           @RequestParam(required = false, defaultValue = "") String court,
                           @RequestParam(required = false) String hearingDate,
                           @RequestParam(required = false) String hearingTime,
                                                      @RequestParam(required = false, defaultValue = "Active") String status,
                           @RequestParam(required = false, defaultValue = "Civil") String type,
                           @RequestParam(required = false, defaultValue = "") String customType,
                           @RequestParam(required = false, defaultValue = "") String description,
                           @RequestParam(required = false, defaultValue = "Evidence") String documentType,
                           @RequestParam(required = false) MultipartFile[] evidence,
                           HttpSession session) {
        if (session.getAttribute("loggedInLawyer") == null) return "redirect:/loginr";
        Client client = clientService.findByUsername(clientUsername);
        if (client == null) {
            return "redirect:/addnewcases?error=clientNotFound";
        }
        if (legalCaseService.findAll().stream().anyMatch(c -> caseNumber.equalsIgnoreCase(c.getCaseNumber()))) {
            return "redirect:/addnewcases?error=caseExists";
        }
        LegalCase legalCase = new LegalCase();
        legalCase.setCaseNumber(caseNumber);
        legalCase.setTitle(title);
        legalCase.setClientUsername(clientUsername);
        legalCase.setClientName(client == null ? clientUsername : client.getFirstName() + " " + client.getLastName());
        legalCase.setCourt(court);
        legalCase.setNextHearing(parseDate(hearingDate));
        legalCase.setStatus(status);
        String finalCaseType = "Other".equalsIgnoreCase(type) && customType != null && !customType.trim().isBlank()
                ? customType.trim() : type;
        legalCase.setType(finalCaseType);
        legalCase.setDescription(description);
        legalCaseService.save(legalCase);
        syncCaseHearing(legalCase, hearingDate, hearingTime, court, status);
        if (evidence != null) {
            for (MultipartFile file : evidence) {
                if (file != null && !file.isEmpty()) {
                    try { saveUploadedFile(file, clientUsername, caseNumber,
                             file.getOriginalFilename(), documentType); }
                    catch (IOException ignored) { }
                }
            }
        }
        return "redirect:/admincasesr?saved=true";
    }

    @GetMapping("/admincaseedit")
    public String editCaseCompat(@RequestParam Long id, Model model, HttpSession session) {
        return editCase(id, model, session);
    }

    @GetMapping("/admincase/edit")
    public String editCase(@RequestParam Long id, Model model, HttpSession session) {
        Lawyer lawyer = (Lawyer) session.getAttribute("loggedInLawyer");
        if (lawyer == null) return "redirect:/loginr";
        model.addAttribute("lawyer", lawyer);
        LegalCase legalCase = legalCaseService.findById(id);
        if (legalCase == null) return "redirect:/admincasesr";
        model.addAttribute("caseItem", legalCase);
        model.addAttribute("clients", clientService.getAllClients());
        return "admincaseedit";
    }

    @PostMapping("/admincase/update")
    public String updateCase(@RequestParam Long id, @RequestParam String caseNumber, @RequestParam String title,
                             @RequestParam String clientUsername, @RequestParam(required=false,defaultValue="") String court,
                             @RequestParam(required=false) String hearingDate, @RequestParam(required=false) String hearingTime,
                             @RequestParam(required=false,defaultValue="Medium") String priority,
                             @RequestParam(required=false,defaultValue="Active") String status, @RequestParam(required=false,defaultValue="Civil") String type,
                             @RequestParam(required=false,defaultValue="") String description, HttpSession session) {
        if (session.getAttribute("loggedInLawyer") == null) return "redirect:/loginr";
        LegalCase c = legalCaseService.findById(id);
        Client client = clientService.findByUsername(clientUsername);
        if (c == null || client == null) return "redirect:/admincasesr?error=invalid";
        c.setCaseNumber(caseNumber); c.setTitle(title); c.setClientUsername(clientUsername);
        c.setClientName((client.getFirstName()+" "+client.getLastName()).trim()); c.setCourt(court);
        c.setNextHearing(parseDate(hearingDate)); c.setPriority(priority); c.setStatus(status); c.setType(type); c.setDescription(description);
        legalCaseService.save(c);
        syncCaseHearing(c, hearingDate, hearingTime, court, status);
        return "redirect:/admincasesr?updated=true";
    }

    /** Keep the client calendar in sync when a lawyer/admin sets the case hearing date. */
    private void syncCaseHearing(LegalCase legalCase, String hearingDate, String hearingTime, String court, String caseStatus) {
        if (legalCase == null || legalCase.getClientUsername() == null || legalCase.getClientUsername().isBlank()
                || hearingDate == null || hearingDate.isBlank()) return;
        try {
            LocalDate date = LocalDate.parse(hearingDate);
            LocalTime time = (hearingTime == null || hearingTime.isBlank()) ? LocalTime.of(9, 0) : LocalTime.parse(hearingTime);
            Hearing h = hearingService.findLatestByCaseNumber(legalCase.getCaseNumber());
            if (h == null) h = new Hearing();
            h.setCaseNumber(legalCase.getCaseNumber());
            h.setClientUsername(legalCase.getClientUsername());
            h.setClientName(legalCase.getClientName());
            h.setCourt(court == null ? "" : court);
            h.setHearingDateTime(LocalDateTime.of(date, time));
            h.setHearingDate(date.toString());
            h.setHearingTime(time.toString());
            h.setHearingType("Hearing");
            h.setStatus("Active".equalsIgnoreCase(caseStatus) || "Pending".equalsIgnoreCase(caseStatus) ? "Scheduled" : caseStatus);
            h.setNotes("Hearing scheduled from case details");
            hearingService.save(h);
        } catch (RuntimeException ignored) {
            // Do not break case saving if an optional calendar sync value is invalid.
        }
    }

    @PostMapping("/admincase/delete")
    public String deleteCase(@RequestParam Long id, HttpSession session) {
        if (session.getAttribute("loggedInLawyer") == null) return "redirect:/loginr";
        legalCaseService.delete(id);
        return "redirect:/admincasesr?deleted=true";
    }

    @GetMapping("/admincalendarr")
    public String adminCalendar(Model model, HttpSession session) {
        if (session.getAttribute("loggedInLawyer") == null) return "redirect:/loginr";
        Lawyer freshLawyer = lawyerService.findByUsername(
                ((Lawyer) session.getAttribute("loggedInLawyer")).getUsername());
        model.addAttribute("lawyer", freshLawyer);
        model.addAttribute("clients", clientService.getAllClients());
        model.addAttribute("hearings", hearingService.findAll());
        return "admincalendarr";
    }

    @GetMapping("/Addhearing")
    public String addHearingPage(Model model, HttpSession session) {
        Lawyer lawyer = (Lawyer) session.getAttribute("loggedInLawyer");
        if (lawyer == null) return "redirect:/loginr";
        model.addAttribute("lawyer", lawyer);
        model.addAttribute("cases", legalCaseService.findAll());
        model.addAttribute("clients", clientService.getAllClients());
        return "Addhearing";
    }

    @PostMapping("/adminhearing/save")
    public String saveHearing(@RequestParam String caseNumber,
                              @RequestParam String clientUsername,
                              @RequestParam String court,
                              @RequestParam(required = false, defaultValue = "") String judge,
                              @RequestParam(required = false, defaultValue = "") String courtroom,
                              @RequestParam String hearingDate,
                              @RequestParam String hearingTime,
                              @RequestParam(required = false, defaultValue = "Scheduled") String status,
                              @RequestParam(required = false, defaultValue = "") String notes,
                              HttpSession session) {
        if (session.getAttribute("loggedInLawyer") == null) return "redirect:/loginr";
        // The selected Client controls which Case can be used for this hearing.
        // Reject any mismatched client/case pair instead of silently rewriting it.
        LegalCase caseItem = legalCaseService.findAll().stream()
                .filter(c -> c.getCaseNumber() != null && caseNumber.equalsIgnoreCase(c.getCaseNumber().trim()))
                .findFirst().orElse(null);
        Client client = clientService.findByUsername(clientUsername == null ? "" : clientUsername.trim());
        if (caseItem == null || client == null || caseItem.getClientUsername() == null
                || !caseItem.getClientUsername().trim().equalsIgnoreCase(client.getUsername().trim())) {
            return "redirect:/Addhearing?error=clientCaseMismatch";
        }

        Hearing hearing = new Hearing();
        hearing.setCaseNumber(caseNumber);
        // Always store the canonical username from the case/client relationship.
        String canonicalClientUsername = client.getUsername().trim();
        hearing.setClientUsername(canonicalClientUsername);
        hearing.setClientName(client == null ? canonicalClientUsername :
                ((client.getFirstName() == null ? "" : client.getFirstName()) + " " +
                 (client.getLastName() == null ? "" : client.getLastName())).trim());
        hearing.setCourt(court);
        hearing.setJudge(judge);
        hearing.setCourtroom(courtroom);
        LocalDate parsedDate = LocalDate.parse(hearingDate);
        LocalTime parsedTime = LocalTime.parse(hearingTime);
        hearing.setHearingDateTime(LocalDateTime.of(parsedDate, parsedTime));
        hearing.setHearingDate(parsedDate.toString());
        hearing.setHearingTime(parsedTime.toString());
        hearing.setHearingType("Hearing");
        hearing.setStatus(status);
        hearing.setNotes(notes);
        hearingService.save(hearing);

        // Keep the case Next Hearing field synchronized with the hearing table.
        // Do not replace the case's client with the dropdown value when the case
        // already has a valid client relationship.
        if (caseItem != null) {
            caseItem.setClientUsername(canonicalClientUsername);
            caseItem.setClientName(client == null ? canonicalClientUsername :
                    ((client.getFirstName() == null ? "" : client.getFirstName()) + " " +
                     (client.getLastName() == null ? "" : client.getLastName())).trim());
            caseItem.setCourt(court);
            caseItem.setNextHearing(LocalDate.parse(hearingDate));
            legalCaseService.save(caseItem);
        }
        return "redirect:/admincalendarr?saved=true";
    }


    @PostMapping("/adminhearing/update")
    @Transactional
    public String updateHearing(@RequestParam Long id,
                                @RequestParam String caseNumber,
                                @RequestParam String clientUsername,
                                @RequestParam String court,
                                @RequestParam(required=false, defaultValue="") String judge,
                                @RequestParam(required=false, defaultValue="") String courtroom,
                                @RequestParam String hearingDate,
                                @RequestParam String hearingTime,
                                @RequestParam(required=false, defaultValue="Scheduled") String status,
                                @RequestParam(required=false, defaultValue="") String notes,
                                HttpSession session) {
        if (session.getAttribute("loggedInLawyer") == null) return "redirect:/loginr";
        Hearing h = hearingService.findById(id);
        if (h == null) return "redirect:/admincalendarr?error=hearingNotFound";

        Client client = clientService.findByUsername(clientUsername);
        LegalCase c = legalCaseService.findAll().stream()
                .filter(x -> x.getCaseNumber() != null && x.getCaseNumber().equalsIgnoreCase(caseNumber.trim()))
                .findFirst().orElse(null);
        if (c != null && c.getClientUsername() != null && !c.getClientUsername().isBlank()) {
            Client caseClient = clientService.findByUsername(c.getClientUsername());
            if (caseClient != null) client = caseClient;
        }

        String canonicalUsername = client != null && client.getUsername() != null
                ? client.getUsername().trim() : clientUsername.trim();
        String fullName = client == null ? canonicalUsername :
                ((client.getFirstName() == null ? "" : client.getFirstName()) + " " +
                 (client.getLastName() == null ? "" : client.getLastName())).trim();

        LocalDate date = LocalDate.parse(hearingDate);
        LocalTime time = LocalTime.parse(hearingTime);
        h.setCaseNumber(caseNumber.trim());
        h.setClientUsername(canonicalUsername);
        h.setClientName(fullName);
        h.setCourt(court == null ? "" : court.trim());
        h.setJudge(judge == null ? "" : judge.trim());
        h.setCourtroom(courtroom == null ? "" : courtroom.trim());
        h.setHearingDateTime(LocalDateTime.of(date, time));
        h.setHearingDate(date.toString());
        h.setHearingTime(time.toString());
        h.setHearingType("Hearing");
        h.setStatus(status);
        h.setNotes(notes == null ? "" : notes.trim());
        hearingService.save(h);

        if (c != null) {
            c.setClientUsername(canonicalUsername);
            c.setClientName(fullName);
            c.setCourt(h.getCourt());
            c.setNextHearing(date);
            legalCaseService.save(c);
        }
        return "redirect:/admincalendarr?updated=true";
    }

    @PostMapping("/adminhearing/delete")
    @Transactional
    public String deleteHearing(@RequestParam Long id, HttpSession session) {
        if (session.getAttribute("loggedInLawyer") == null) return "redirect:/loginr";
        Hearing h = hearingService.findById(id);
        if (h != null) {
            hearingService.delete(id);
            // Refresh the related case's next hearing from the latest remaining hearing.
            if (h.getCaseNumber() != null && !h.getCaseNumber().isBlank()) {
                LegalCase c = legalCaseService.findAll().stream()
                        .filter(x -> h.getCaseNumber().equalsIgnoreCase(x.getCaseNumber()))
                        .findFirst().orElse(null);
                if (c != null) {
                    Hearing latest = hearingService.findLatestByCaseNumber(h.getCaseNumber());
                    c.setNextHearing(latest == null || latest.getHearingDateTime() == null
                            ? null : latest.getHearingDateTime().toLocalDate());
                    legalCaseService.save(c);
                }
            }
        }
        return "redirect:/admincalendarr?deleted=true";
    }

    @GetMapping("/AddnewClient")
    public String addNewClientPage(HttpSession session) {
        if (session.getAttribute("loggedInLawyer") == null) return "redirect:/loginr";
        return "AddnewClient";
    }

    @PostMapping("/adminclient/create")
    public String createClient(@RequestParam String firstName,
                               @RequestParam String lastName,
                               @RequestParam String username,
                               @RequestParam String email,
                               @RequestParam String phone,
                               @RequestParam String address,
                               @RequestParam(required = false, defaultValue = "") String dateOfBirth,
                               @RequestParam String password,
                               @RequestParam(required = false, defaultValue = "") String passkey,
                               HttpSession session) {
        if (session.getAttribute("loggedInLawyer") == null) return "redirect:/loginr";
        if (isUsernameTaken(username)) return "redirect:/AddnewClient?error=username";
        Client client = new Client();
        client.setFirstName(firstName);
        client.setLastName(lastName);
        client.setUsername(username.trim());
        client.setEmail(email);
        client.setPhone(phone);
        client.setAddress(address);
        client.setDateOfBirth(dateOfBirth);
        client.setPassword(password);
        client.setPasskey(passkey == null ? "" : passkey.trim());
        client.setRole("client");
        Lawyer currentLawyer = (Lawyer) session.getAttribute("loggedInLawyer");
        if (currentLawyer != null) client.setLawyerUsername(currentLawyer.getUsername());
        clientService.saveClient(client);
        return "redirect:/adminclientr?saved=true";
    }

    @GetMapping("/adminclientr")
    public String adminClients(Model model, HttpSession session) {
        if (session.getAttribute("loggedInLawyer") == null) return "redirect:/loginr";

        Lawyer freshLawyer = lawyerService.findByUsername(
                ((Lawyer) session.getAttribute("loggedInLawyer")).getUsername());
        model.addAttribute("lawyer", freshLawyer);
        List<Client> clients = clientService.getAllClients();
        model.addAttribute("clients", clients);

        // Build per-client case statistics so the Admin > Clients page shows
        // each client's own totals instead of hard-coded/global values.
        Map<String, Long> clientCaseCounts = new LinkedHashMap<>();
        Map<String, Long> clientActiveCounts = new LinkedHashMap<>();
        Map<String, Long> clientClosedCounts = new LinkedHashMap<>();

        for (Client client : clients) {
            String username = client.getUsername();
            List<LegalCase> clientCases = new java.util.ArrayList<>();
            if (username != null && !username.isBlank()) {
                for (LegalCase c : legalCaseService.findAll()) {
                    if (c.getClientUsername() != null && c.getClientUsername().trim().equalsIgnoreCase(username.trim())) {
                        clientCases.add(c);
                    }
                }
            }

            long total = clientCases.size();
            long active = clientCases.stream()
                    .filter(c -> "Active".equalsIgnoreCase(c.getStatus()))
                    .count();
            long closed = clientCases.stream()
                    .filter(c -> "Closed".equalsIgnoreCase(c.getStatus()))
                    .count();

            clientCaseCounts.put(username, total);
            clientActiveCounts.put(username, active);
            clientClosedCounts.put(username, closed);
        }

        model.addAttribute("clientCaseCounts", clientCaseCounts);
        model.addAttribute("clientActiveCounts", clientActiveCounts);
        model.addAttribute("clientClosedCounts", clientClosedCounts);

        return "adminclientr";
    }

    @GetMapping("/adminclientedit")
    public String adminClientEdit(@RequestParam Long id, Model model, HttpSession session) {
        if (session.getAttribute("loggedInLawyer") == null) return "redirect:/loginr";
        Client client = clientService.getClientById(id);
        if (client == null) return "redirect:/adminclientr";
        model.addAttribute("client", client);
        return "adminclientedit";
    }

    @PostMapping("/admin/document/delete")
    public String adminDeleteDocument(@RequestParam Long id, @RequestParam String clientUsername, HttpSession session) {
        if (session.getAttribute("loggedInLawyer") == null) return "redirect:/loginr";

        Document document = documentService.findAll().stream()
                .filter(d -> id.equals(d.getId()))
                .findFirst().orElse(null);
        if (document == null) return "redirect:/adminclientr";

        String requestedClient = clientUsername == null ? "" : clientUsername.trim();
        String documentClient = document.getClientUsername() == null ? "" : document.getClientUsername().trim();
        if (requestedClient.isBlank() || !documentClient.equalsIgnoreCase(requestedClient)) {
            return "redirect:/adminclientr";
        }

        try {
            if (document.getFilePath() != null && !document.getFilePath().isBlank()) {
                Files.deleteIfExists(Path.of(document.getFilePath()));
            }
        } catch (IOException ignored) {
            // Keep the database deletion independent of a missing physical file.
        }
        documentService.deleteById(id);
        return "redirect:/adminreportr?deleted=true";
    }

    @GetMapping("/adminclientview")
    public String adminClientView(@RequestParam Long id, Model model, HttpSession session) {
        if (session.getAttribute("loggedInLawyer") == null) return "redirect:/loginr";

        Client client = clientService.getClientById(id);
        if (client == null) return "redirect:/adminclientr";

        // The Reports page groups uploaded documents by the client's username.
        // Use that exact same source-of-truth here so clicking a client card
        // shows the very same documents that appear under that client in
        // Admin -> Reports. Do not use a separate/static document list.
        String clientUsername = client.getUsername() == null ? "" : client.getUsername().trim();
        List<Document> allDocuments = documentService.findAll();
        List<Document> clientDocuments = allDocuments.stream()
                .filter(d -> d.getClientUsername() != null
                        && !clientUsername.isBlank()
                        && d.getClientUsername().trim().equalsIgnoreCase(clientUsername))
                .toList();

        model.addAttribute("client", client);
        model.addAttribute("clientDocuments", clientDocuments);
        model.addAttribute("documents", clientDocuments);
        model.addAttribute("lawyer", session.getAttribute("loggedInLawyer"));
        model.addAttribute("cases", legalCaseService.findAll().stream()
                .filter(c -> c.getClientUsername() != null
                        && !clientUsername.isBlank()
                        && c.getClientUsername().trim().equalsIgnoreCase(clientUsername))
                .toList());
        return "adminclientview";
    }

    @PostMapping("/adminclient/update")
    @Transactional
    public String updateClient(@RequestParam Long id,
                               @RequestParam String firstName,
                               @RequestParam String lastName,
                               @RequestParam String email,
                               @RequestParam String phone,
                               @RequestParam String address,
                               @RequestParam(required=false, defaultValue="") String dateOfBirth,
                               @RequestParam(required=false, defaultValue="") String profileImageUrl,
                               @RequestParam(required=false) MultipartFile profileImage,
                               HttpSession session) {
        if (session.getAttribute("loggedInLawyer") == null) return "redirect:/loginr";

        Client client = clientService.getClientById(id);
        if (client == null) return "redirect:/adminclientr?error=clientNotFound";

        // Update the actual row from DB; never create a second Client row.
        client.setFirstName(firstName == null ? "" : firstName.trim());
        client.setLastName(lastName == null ? "" : lastName.trim());
        client.setEmail(email == null ? "" : email.trim());
        client.setPhone(phone == null ? "" : phone.trim());
        client.setAddress(address == null ? "" : address.trim());
        client.setDateOfBirth(dateOfBirth == null ? "" : dateOfBirth.trim());

        try {
            if (profileImage != null && !profileImage.isEmpty()) {
                client.setProfileImageUrl(toDataUrl(profileImage));
            } else if (profileImageUrl != null && !profileImageUrl.trim().isBlank()) {
                client.setProfileImageUrl(profileImageUrl.trim());
            }
        } catch (IOException ex) {
            return "redirect:/adminclientedit?id=" + id + "&imageError=true";
        }

        clientService.saveClient(client);
        return "redirect:/adminclientr?updated=true";
    }

    @PostMapping("/adminclientdelete")
    @Transactional
    public String deleteClient(@RequestParam Long id, HttpSession session) {
        if (session.getAttribute("loggedInLawyer") == null) return "redirect:/loginr";
        Client client = clientService.getClientById(id);
        if (client != null) {
            // Remove dependent data first so the deleted client disappears
            // consistently from all client/case/hearing/document views.
            String username = client.getUsername();
            if (username != null && !username.isBlank()) {
                for (LegalCase c : legalCaseService.findAll()) {
                    if (username.equalsIgnoreCase(c.getClientUsername())) {
                        c.setClientUsername("");
                        c.setClientName("");
                        legalCaseService.save(c);
                    }
                }
                for (Hearing h : hearingService.findAll()) {
                    if (username.equalsIgnoreCase(h.getClientUsername())) {
                        h.setClientUsername("");
                        h.setClientName("");
                        hearingService.save(h);
                    }
                }
            }
            clientService.deleteClient(id);
        }
        return "redirect:/adminclientr?deleted=true";
    }

    @GetMapping("/Adminprofile")
    public String adminProfile(Model model, HttpSession session) {
        Lawyer lawyer = (Lawyer) session.getAttribute("loggedInLawyer");
        if (lawyer == null) return "redirect:/loginr";
        model.addAttribute("lawyer", lawyer);
        model.addAttribute("clients", clientService.getAllClients());
        return "Adminprofile";
    }

    @PostMapping("/admin/profile/update")
    @Transactional
    public String updateLawyerProfile(@RequestParam String firstName,
                                      @RequestParam(required = false, defaultValue = "") String lastName,
                                      @RequestParam String email,
                                      @RequestParam String phone,
                                      @RequestParam(required = false, defaultValue = "") String dateOfBirth,
                                      @RequestParam(required = false, defaultValue = "") String passkey,
                                      @RequestParam(required = false, defaultValue = "") String barCouncilNo,
                                      @RequestParam(required = false, defaultValue = "") String officeAddress,
                                      @RequestParam(required = false, defaultValue = "") String shortBio,
                                      @RequestParam(required = false, defaultValue = "") String experience,
                                      @RequestParam(required = false, defaultValue = "") String practiceAreas,
                                      @RequestParam(required = false, defaultValue = "") String officeHours,
                                      @RequestParam(required = false, defaultValue = "") String officeDays,
                                      @RequestParam(required = false, defaultValue = "") String about,
                                      @RequestParam(required = false, defaultValue = "") String profileImageUrl,
                                      @RequestParam(required = false) MultipartFile profileImage,
                                      HttpSession session) {
        Lawyer logged = (Lawyer) session.getAttribute("loggedInLawyer");
        if (logged == null || logged.getUsername() == null || logged.getUsername().isBlank()) {
            return "redirect:/loginr";
        }

        // Always update the REAL Lawyer row already stored in MySQL.
        // This prevents a stale session object from creating/displaying an
        // incorrect row after profile edits.
        Lawyer lawyer = lawyerService.findByUsername(logged.getUsername().trim());
        if (lawyer == null) {
            return "redirect:/loginr?error=lawyerNotFound";
        }

        lawyer.setFirstName(firstName == null ? "" : firstName.trim());
        lawyer.setLastName(lastName == null ? "" : lastName.trim());
        lawyer.setEmail(email == null ? "" : email.trim());
        lawyer.setPhone(phone == null ? "" : phone.trim());
        lawyer.setDateOfBirth(dateOfBirth == null ? "" : dateOfBirth.trim());

        // Keep the existing passkey unless the user explicitly enters a new one.
        if (passkey != null && !passkey.trim().isBlank()) {
            lawyer.setPasskey(passkey.trim());
        }

        lawyer.setBarCouncilNo(barCouncilNo == null ? "" : barCouncilNo.trim());
        lawyer.setOfficeAddress(officeAddress == null ? "" : officeAddress.trim());
        lawyer.setShortBio(shortBio == null ? "" : shortBio.trim());
        String submittedExperience = experience == null ? "" : experience.trim();
        if (!submittedExperience.isBlank()) {
            Matcher submittedMatcher = Pattern.compile("\\d+").matcher(submittedExperience);
            if (submittedMatcher.find()) {
                String submittedNumber = submittedMatcher.group();
                String currentRaw = lawyer.getExperience();
                Matcher currentMatcher = currentRaw == null ? null : Pattern.compile("\\d+").matcher(currentRaw);
                String currentNumber = null;
                if (currentMatcher != null && currentMatcher.find()) currentNumber = currentMatcher.group();
                if (lawyer.getExperienceStartDate() == null || !submittedNumber.equals(currentNumber)) {
                    lawyer.setExperienceStartDate(LocalDate.now());
                }
            }
        } else if (lawyer.getExperienceStartDate() != null) {
            lawyer.setExperienceStartDate(null);
        }
        lawyer.setExperience(submittedExperience);
        lawyer.setPracticeAreas(practiceAreas == null ? "" : practiceAreas.trim());
        lawyer.setOfficeHours(officeHours == null ? "" : officeHours.trim());
        lawyer.setOfficeDays(officeDays == null ? "" : officeDays.trim());
        lawyer.setAbout(about == null ? "" : about.trim());

        try {
            if (profileImage != null && !profileImage.isEmpty()) {
                lawyer.setProfileImageUrl(toDataUrl(profileImage));
            } else if (profileImageUrl != null && !profileImageUrl.trim().isBlank()
                    && !profileImageUrl.trim().equals(lawyer.getProfileImageUrl())) {
                lawyer.setProfileImageUrl(profileImageUrl.trim());
            }
        } catch (IOException ex) {
            return "redirect:/Adminprofile?imageError=true";
        }

        // Save the same Lawyer account row; username/password are never replaced.
        Lawyer saved = lawyerService.saveLawyer(lawyer);

        // Refresh session from the saved DB entity so every page immediately
        // shows the updated Lawyer name/photo/details and login still uses
        // the exact same username/password.
        Lawyer fresh = lawyerService.findByUsername(saved.getUsername());
        session.setAttribute("loggedInLawyer", fresh != null ? fresh : saved);
        session.setAttribute("role", "admin");

        return "redirect:/Adminprofile?saved=true";
    }

    @PostMapping("/admin/profile/passkey")
    public String updateLawyerProfilePasskey(@RequestParam String passkey, HttpSession session) {
        Lawyer logged = (Lawyer) session.getAttribute("loggedInLawyer");
        if (logged == null) return "redirect:/loginr";
        String cleanPasskey = passkey == null ? "" : passkey.trim();
        if (cleanPasskey.isBlank()) {
            return "redirect:/Adminprofile?passkeyError=required";
        }
        Lawyer lawyer = lawyerService.findByUsername(logged.getUsername());
        if (lawyer == null) return "redirect:/loginr";
        lawyer.setPasskey(cleanPasskey);
        lawyerService.saveLawyer(lawyer);
        session.setAttribute("loggedInLawyer", lawyer);
        return "redirect:/Adminprofile?passkeyUpdated=true";
    }

    @PostMapping("/admin/password/update")
    public String updateAdminPassword(@RequestParam String currentPass,
                                      @RequestParam String newPass,
                                      @RequestParam String confirmPass,
                                      HttpSession session) {
        Lawyer lawyer = (Lawyer) session.getAttribute("loggedInLawyer");
        if (lawyer == null) return "redirect:/loginr";
        if (!lawyer.getPassword().equals(currentPass) || !newPass.equals(confirmPass)) {
            return "redirect:/Adminprofile?passwordError=true";
        }
        lawyer.setPassword(newPass);
        lawyerService.saveLawyer(lawyer);
        session.setAttribute("loggedInLawyer", lawyer);
        return "redirect:/Adminprofile?passwordUpdated=true";
    }

    @GetMapping("/adminreportr")
    public String adminReport(Model model, HttpSession session) {
        if (session.getAttribute("loggedInLawyer") == null) return "redirect:/loginr";
        model.addAttribute("totalCases", legalCaseService.count());
        model.addAttribute("activeCases", legalCaseService.countActive());
        model.addAttribute("totalClients", clientService.getAllClients().size());
        model.addAttribute("totalDocuments", documentService.count());
        model.addAttribute("totalHearings", hearingService.findAll().size());
        model.addAttribute("lawyer", session.getAttribute("loggedInLawyer"));
        model.addAttribute("clients", clientService.getAllClients());
        model.addAttribute("cases", legalCaseService.findAll());
        model.addAttribute("documents", documentService.findAll());

        // Keep uploaded documents strictly grouped by the owning client.
        Map<String, List<Document>> documentsByClient = new LinkedHashMap<>();
        List<Document> allDocuments = documentService.findAll();
        for (Client c : clientService.getAllClients()) {
            String username = c.getUsername();
            if (username != null && !username.isBlank()) {
                List<Document> owned = allDocuments.stream()
                        .filter(d -> d.getClientUsername() != null
                                && d.getClientUsername().trim().equalsIgnoreCase(username.trim()))
                        .toList();
                documentsByClient.put(username, owned);
            }
        }
        model.addAttribute("documentsByClient", documentsByClient);

        // Keep the same client ownership, but also group documents by case.
        // A blank case number is a personal document; a case number belongs
        // only to that client's matching case.
        Map<String, Map<String, List<Document>>> documentsByClientCase = new LinkedHashMap<>();
        for (Client c : clientService.getAllClients()) {
            String username = c.getUsername();
            if (username != null && !username.isBlank()) {
                Map<String, List<Document>> byCase = new LinkedHashMap<>();
                for (Document d : allDocuments) {
                    if (d.getClientUsername() != null
                            && d.getClientUsername().trim().equalsIgnoreCase(username.trim())
                            && d.getCaseNumber() != null
                            && !d.getCaseNumber().trim().isBlank()) {
                        String caseNo = d.getCaseNumber().trim();
                        byCase.computeIfAbsent(caseNo, k -> new java.util.ArrayList<>()).add(d);
                    }
                }
                documentsByClientCase.put(username, byCase);
            }
        }
        model.addAttribute("documentsByClientCase", documentsByClientCase);

        Map<String, Long> clientIds = new HashMap<>();
        for (Client c : clientService.getAllClients()) {
            if (c.getUsername() != null) clientIds.put(c.getUsername(), c.getId());
        }
        model.addAttribute("clientIds", clientIds);
        return "adminreportr";
    }

    @PostMapping({"/admin/notification/send", "/lawyer/notification/send"})
    @ResponseBody
    public String sendAdminNotification(@RequestParam String recipientRole,
                                        @RequestParam String recipientUsername,
                                        @RequestParam String message,
                                        @RequestParam(required=false,defaultValue="false") boolean important,
                                        HttpSession session) {
        Lawyer sender = (Lawyer) session.getAttribute("loggedInLawyer");
        if (sender == null) return "UNAUTHORIZED";
        if (message == null || message.isBlank()) return "EMPTY";
        if (recipientRole == null || recipientRole.isBlank() || recipientUsername == null || recipientUsername.isBlank()) return "RECIPIENT_REQUIRED";
        if ("client".equalsIgnoreCase(recipientRole)) {
            // Admin alerts are intentionally sent to one selected client only.
            if ("all".equalsIgnoreCase(recipientUsername)) return "RECIPIENT_REQUIRED";
            Client client = clientService.findByUsername(recipientUsername);
            if (client == null) return "CLIENT_NOT_FOUND";
            saveNotification(client.getUsername(), "client", sender.getUsername(), message, important);
            return "OK";
        }
        if ("lawyer".equalsIgnoreCase(recipientRole)) {
            Lawyer recipient = lawyerService.findByUsername(recipientUsername);
            if (recipient == null) return "LAWYER_NOT_FOUND";
            saveNotification(recipient.getUsername(), "lawyer", sender.getUsername(), message, important);
            return "OK";
        }
        return "INVALID_RECIPIENT";
    }

    private void saveNotification(String recipientUsername, String recipientRole, String sender, String message, boolean important) {
        Notification n = new Notification();
        n.setClientUsername("client".equalsIgnoreCase(recipientRole) ? recipientUsername : null);
        n.setRecipientUsername(recipientUsername);
        n.setRecipientRole(recipientRole);
        n.setSenderUsername(sender);
        n.setMessage(message);
        n.setImportant(important);
        n.setCreatedAt(LocalDateTime.now());
        n.setKind("ALERT");
        n.setPopup(true);
        n.setRead(false);
        notificationService.save(n);
    }

    @GetMapping("/admin/notifications/sent")
    @ResponseBody
    public List<Notification> adminSentNotifications(HttpSession session) {
        Lawyer sender = (Lawyer) session.getAttribute("loggedInLawyer");
        return sender == null ? List.of() : notificationService.findBySenderUsername(sender.getUsername());
    }

    @GetMapping("/client/notifications")
    @ResponseBody
    public List<Notification> clientNotifications(HttpSession session) {
        Client client = (Client) session.getAttribute("loggedInClient");
        return client == null ? List.of() : notificationService.findByClientUsername(client.getUsername());
    }

    @GetMapping("/user/notifications")
    @ResponseBody
    public List<Notification> userNotifications(HttpSession session) {
        Client client = (Client) session.getAttribute("loggedInClient");
        if (client != null) return notificationService.findByRecipientUsername(client.getUsername());
        Lawyer lawyer = (Lawyer) session.getAttribute("loggedInLawyer");
        if (lawyer != null) return notificationService.findByRecipientUsername(lawyer.getUsername());
        return List.of();
    }

    @PostMapping("/client/notifications/{id}/read")
    @ResponseBody
    public String markClientNotificationRead(@PathVariable Long id, HttpSession session) {
        Client client = (Client) session.getAttribute("loggedInClient");
        if (client == null) return "UNAUTHORIZED";
        if (id == null) return "NOT_FOUND";

        for (Notification n : notificationService.findByClientUsername(client.getUsername())) {
            if (id.equals(n.getId())) {
                n.setRead(true);
                notificationService.save(n);
                return "OK";
            }
        }
        return "NOT_FOUND";
    }


    @GetMapping("/lawyer/notifications/sent")
    @ResponseBody
    public List<Notification> lawyerSentNotifications(HttpSession session) {
        Lawyer lawyer = (Lawyer) session.getAttribute("loggedInLawyer");
        if (lawyer == null || lawyer.getUsername() == null || lawyer.getUsername().isBlank()) {
            return List.of();
        }
        return notificationService.findBySenderUsername(lawyer.getUsername().trim());
    }

    @GetMapping("/lawyer/notifications/sent/{id}/status")
    @ResponseBody
    public Map<String,Object> lawyerNotificationStatus(@PathVariable Long id, HttpSession session) {
        Lawyer lawyer = (Lawyer) session.getAttribute("loggedInLawyer");
        if (lawyer == null || id == null) return Map.of("ok", false, "seen", false);
        for (Notification n : notificationService.findBySenderUsername(lawyer.getUsername())) {
            if (id.equals(n.getId())) {
                return Map.of("ok", true, "seen", n.getRead());
            }
        }
        return Map.of("ok", false, "seen", false);
    }

    @PostMapping("/user/notifications/{id}/read")
    @ResponseBody
    public String markUserNotificationRead(@PathVariable Long id, HttpSession session) {
        String username = null;
        Client client = (Client) session.getAttribute("loggedInClient");
        if (client != null) username = client.getUsername();

        if (username == null) {
            Lawyer lawyer = (Lawyer) session.getAttribute("loggedInLawyer");
            if (lawyer != null) username = lawyer.getUsername();
        }

        if (username == null || id == null) return "UNAUTHORIZED";

        for (Notification n : notificationService.findByRecipientUsername(username)) {
            if (id.equals(n.getId())) {
                n.setRead(true);
                notificationService.save(n);
                return "OK";
            }
        }
        return "NOT_FOUND";
    }

    @PostMapping("/admin/document/upload")
    public String adminDocumentUpload(@RequestParam MultipartFile file, @RequestParam String clientUsername,
                                      @RequestParam(required=false,defaultValue="") String caseNumber,
                                      @RequestParam(required=false,defaultValue="Document") String title,
                                      @RequestParam(required=false,defaultValue="Other") String documentType,
                                      HttpSession session) throws IOException {
        if (session.getAttribute("loggedInLawyer") == null) return "redirect:/loginr";
        Client client = clientService.findByUsername(clientUsername);
        if (client == null) return "redirect:/adminreportr?error=clientNotFound";

        // A document is always owned by the selected client. If it is case-related,
        // the selected case must also belong to that same client. Never accept a
        // case from another client's case list. A blank case number means personal.
        String normalizedClientUsername = client.getUsername() == null ? "" : client.getUsername().trim();
        String normalizedCaseNumber = caseNumber == null ? "" : caseNumber.trim();
        if (!normalizedCaseNumber.isBlank()) {
            final String lookupCaseNumber = normalizedCaseNumber;
            LegalCase selectedCase = legalCaseService.findAll().stream()
                    .filter(c -> c.getCaseNumber() != null
                            && lookupCaseNumber.equalsIgnoreCase(c.getCaseNumber().trim()))
                    .findFirst().orElse(null);
            if (selectedCase == null) {
                return "redirect:/adminreportr?error=caseNotFound";
            }
            String caseOwner = selectedCase.getClientUsername() == null ? "" : selectedCase.getClientUsername().trim();
            if (normalizedClientUsername.isBlank() || !normalizedClientUsername.equalsIgnoreCase(caseOwner)) {
                return "redirect:/adminreportr?error=caseClientMismatch";
            }
            // Store the canonical case number from the actual case record.
            normalizedCaseNumber = selectedCase.getCaseNumber().trim();
        } else {
            normalizedCaseNumber = "";
        }

        saveUploadedFile(file, normalizedClientUsername, normalizedCaseNumber, title, documentType);
        return "redirect:/adminreportr?uploaded=true";
    }

    @GetMapping("/admin/report/export")
    public ResponseEntity<byte[]> exportReport(HttpSession session) {
        if (session.getAttribute("loggedInLawyer") == null) return ResponseEntity.status(302).header(HttpHeaders.LOCATION, "/loginr").build();
        StringBuilder csv = new StringBuilder();
        csv.append("Case ID,Title,Client,Court,Next Hearing,Priority,Status,Type\n");
        for (LegalCase c : legalCaseService.findAll()) { fillClientName(c);
            csv.append(csv(c.getCaseNumber())).append(',').append(csv(c.getTitle())).append(',').append(csv(c.getClientName())).append(',')
                    .append(csv(c.getCourt())).append(',').append(csv(String.valueOf(c.getNextHearing()))).append(',').append(csv(c.getPriority())).append(',')
                    .append(csv(c.getStatus())).append(',').append(csv(c.getType())).append('\n');
        }
        return ResponseEntity.ok().header(HttpHeaders.CONTENT_DISPOSITION,"attachment; filename=Courtsync_Report.csv").header(HttpHeaders.CONTENT_TYPE,"text/csv; charset=UTF-8").body(csv.toString().getBytes(java.nio.charset.StandardCharsets.UTF_8));
    }

    private String csv(String value) { return "\"" + (value == null ? "" : value.replace("\"", "\"\"")) + "\""; }

    /* ================= CLIENT ================= */

    @GetMapping("/clientdashr")
    public String clientDashboard(Model model, HttpSession session) {
        Client logged = (Client) session.getAttribute("loggedInClient");
        if (logged == null) return "redirect:/loginr";
        Client client = clientService.findByUsername(logged.getUsername());
        if (client == null) return "redirect:/loginr";
        session.setAttribute("loggedInClient", client);

        String username = client.getUsername() == null ? "" : client.getUsername().trim();

        // IMPORTANT: dashboard statistics are calculated only from this logged-in
        // client's cases. Match usernames case-insensitively so every client account
        // keeps its own cases even if old DB rows use different username casing.
        List<LegalCase> clientCases = new java.util.ArrayList<>();
        for (LegalCase c : legalCaseService.findAll()) {
            if (c.getClientUsername() != null && c.getClientUsername().trim().equalsIgnoreCase(username)) {
                clientCases.add(c);
            }
        }
        long clientTotalCases = clientCases.size();
        long clientActiveCases = clientCases.stream()
                .filter(c -> "Active".equalsIgnoreCase(c.getStatus()))
                .count();
        long clientClosedCases = clientCases.stream()
                .filter(c -> "Closed".equalsIgnoreCase(c.getStatus()))
                .count();

        model.addAttribute("client", client);
        model.addAttribute("cases", clientCases);
        model.addAttribute("clientTotalCases", clientTotalCases);
        model.addAttribute("clientActiveCases", clientActiveCases);
        model.addAttribute("clientClosedCases", clientClosedCases);
        // The Hearing table is the source of truth for exact client hearing date/time.
        // LegalCase.nextHearing is only a date-only legacy fallback when no Hearing row exists.
        List<Hearing> dashboardHearings = new java.util.ArrayList<>();
        java.util.Set<String> dashboardKeys = new java.util.HashSet<>();
        java.util.Set<String> casesWithRealHearings = new java.util.HashSet<>();

        for (Hearing h : hearingService.findAll()) {
            boolean userMatch = h.getClientUsername() != null
                    && h.getClientUsername().trim().equalsIgnoreCase(username);
            boolean caseMatch = false;
            if (!userMatch && h.getCaseNumber() != null) {
                for (LegalCase c : clientCases) {
                    if (c.getCaseNumber() != null
                            && c.getCaseNumber().trim().equalsIgnoreCase(h.getCaseNumber().trim())) {
                        caseMatch = true;
                        break;
                    }
                }
            }
            if ((userMatch || caseMatch) && h.getHearingDateTime() != null) {
                String caseKey = h.getCaseNumber() == null ? "" : h.getCaseNumber().trim().toLowerCase();
                String key = caseKey + "|" + h.getHearingDateTime();
                if (dashboardKeys.add(key)) dashboardHearings.add(h);
                if (!caseKey.isEmpty()) casesWithRealHearings.add(caseKey);
            }
        }

        for (LegalCase c : clientCases) {
            if (c.getCaseNumber() == null || c.getNextHearing() == null) continue;
            String caseKey = c.getCaseNumber().trim().toLowerCase();
            if (casesWithRealHearings.contains(caseKey)) continue;

            Hearing fallback = new Hearing();
            fallback.setCaseNumber(c.getCaseNumber());
            fallback.setClientUsername(username);
            fallback.setClientName(c.getClientName());
            fallback.setCourt(c.getCourt());
            fallback.setHearingDateTime(LocalDateTime.of(c.getNextHearing(), LocalTime.of(9, 0)));
            fallback.setStatus(c.getStatus() == null ? "Scheduled" : c.getStatus());
            if (dashboardKeys.add(caseKey + "|" + fallback.getHearingDateTime())) {
                dashboardHearings.add(fallback);
            }
        }

        dashboardHearings.sort(java.util.Comparator.comparing(
                Hearing::getHearingDateTime,
                java.util.Comparator.nullsLast(java.util.Comparator.naturalOrder())));

        model.addAttribute("hearings", dashboardHearings);
        model.addAttribute("nextHearings", dashboardHearings.stream()
                .filter(h -> h.getHearingDateTime() != null
                        && !h.getHearingDateTime().isBefore(LocalDateTime.now()))
                .collect(java.util.stream.Collectors.toList()));
        java.util.Map<String,Hearing> caseNextHearingMap = new java.util.HashMap<>();
        for (Hearing h : dashboardHearings) {
            if (h.getCaseNumber() == null || h.getHearingDateTime() == null) continue;
            String key = h.getCaseNumber().trim().toLowerCase();
            if (!caseNextHearingMap.containsKey(key)
                    || h.getHearingDateTime().isBefore(caseNextHearingMap.get(key).getHearingDateTime())) {
                caseNextHearingMap.put(key, h);
            }
        }
        model.addAttribute("caseNextHearingMap", caseNextHearingMap);
        model.addAttribute("lawyer", findLawyerForClient(client));
        return "clientdashr";
    }

    @GetMapping("/clientcalr")
    public String clientCalendar(Model model, HttpSession session) {
        Client logged = (Client) session.getAttribute("loggedInClient");
        if (logged == null) return "redirect:/loginr";
        Client client = clientService.findByUsername(logged.getUsername());
        if (client == null) return "redirect:/loginr";
        session.setAttribute("loggedInClient", client);
        String canonicalUsername = client.getUsername() == null ? "" : client.getUsername().trim();
        // Resolve the client from the logged-in Client row first. Do not rely only
        // on hearing.clientUsername because older hearing rows may contain a
        // different/case-variant username.
        List<LegalCase> allCases = legalCaseService.findAll();
        List<LegalCase> clientCases = new java.util.ArrayList<>();
        for (LegalCase c : allCases) {
            if (c.getClientUsername() != null && c.getClientUsername().trim().equalsIgnoreCase(canonicalUsername)) {
                clientCases.add(c);
            }
        }

        List<Hearing> allHearings = hearingService.findAll();
        List<Hearing> calendarHearings = new java.util.ArrayList<>();
        java.util.Set<String> clientCaseNumbers = new java.util.HashSet<>();
        for (LegalCase c : clientCases) {
            if (c.getCaseNumber() != null) clientCaseNumbers.add(c.getCaseNumber().trim().toLowerCase());
        }

        // Include hearings either directly addressed to this client OR linked to
        // one of the client's cases. This makes Admin Calendar -> Client Calendar
        // reliable for both new and old DB records.
        for (Hearing h : allHearings) {
            boolean usernameMatch = h.getClientUsername() != null
                    && h.getClientUsername().trim().equalsIgnoreCase(canonicalUsername);
            boolean caseMatch = h.getCaseNumber() != null
                    && clientCaseNumbers.contains(h.getCaseNumber().trim().toLowerCase());
            if (usernameMatch || caseMatch) calendarHearings.add(h);
        }

        java.util.Set<String> hearingKeys = new java.util.HashSet<>();
        java.util.Set<String> casesWithRealHearings = new java.util.HashSet<>();

        for (Hearing h : calendarHearings) {
            if (h.getCaseNumber() != null && h.getHearingDateTime() != null) {
                String caseKey = h.getCaseNumber().trim().toLowerCase();
                hearingKeys.add(caseKey + "|" + h.getHearingDateTime());
                casesWithRealHearings.add(caseKey);
            }
        }

        // Do not create a fake 09:00 hearing when an actual Hearing row exists.
        // Only legacy cases without a Hearing row get a date-only 09:00 fallback.
        for (LegalCase c : clientCases) {
            if (c.getCaseNumber() == null || c.getNextHearing() == null) continue;
            String caseKey = c.getCaseNumber().trim().toLowerCase();
            if (casesWithRealHearings.contains(caseKey)) continue;

            Hearing fallback = new Hearing();
            fallback.setCaseNumber(c.getCaseNumber());
            fallback.setClientUsername(canonicalUsername);
            fallback.setClientName(c.getClientName());
            fallback.setCourt(c.getCourt());
            fallback.setHearingDateTime(LocalDateTime.of(c.getNextHearing(), LocalTime.of(9, 0)));
            fallback.setStatus(c.getStatus() == null ? "Scheduled" : c.getStatus());
            if (hearingKeys.add(caseKey + "|" + fallback.getHearingDateTime())) {
                calendarHearings.add(fallback);
            }
        }

        calendarHearings.sort(java.util.Comparator.comparing(
                Hearing::getHearingDateTime,
                java.util.Comparator.nullsLast(java.util.Comparator.naturalOrder())));

        model.addAttribute("hearings", calendarHearings);
        model.addAttribute("cases", clientCases);
        model.addAttribute("client", client);
        model.addAttribute("lawyer", findLawyerForClient(client));
        return "clientcalr";
    }

    @GetMapping("/clientdocumentsr")
    public String clientDocuments(Model model, HttpSession session) {
        Client logged = (Client) session.getAttribute("loggedInClient");
        if (logged == null) return "redirect:/loginr";
        Client client = clientService.findByUsername(logged.getUsername());
        if (client == null) return "redirect:/loginr";
        session.setAttribute("loggedInClient", client);
        List<Document> clientDocuments = new java.util.ArrayList<>();
        for (Document d : documentService.findAll()) {
            if (d.getClientUsername() != null && d.getClientUsername().trim().equalsIgnoreCase(client.getUsername().trim())) {
                clientDocuments.add(d);
            }
        }
        List<LegalCase> clientCases = new java.util.ArrayList<>();
        for (LegalCase c : legalCaseService.findAll()) {
            if (c.getClientUsername() != null && c.getClientUsername().trim().equalsIgnoreCase(client.getUsername().trim())) {
                clientCases.add(c);
            }
        }
        model.addAttribute("documents", clientDocuments);
        model.addAttribute("cases", clientCases);

        Map<String, List<Document>> clientDocumentsByCase = new LinkedHashMap<>();
        for (Document d : clientDocuments) {
            if (d.getCaseNumber() != null && !d.getCaseNumber().trim().isBlank()) {
                String caseNo = d.getCaseNumber().trim();
                clientDocumentsByCase.computeIfAbsent(caseNo, k -> new java.util.ArrayList<>()).add(d);
            }
        }
        model.addAttribute("documentsByCase", clientDocumentsByCase);

        model.addAttribute("client", client);
        model.addAttribute("lawyer", findLawyerForClient(client));
        return "clientdocumentsr";
    }

    @PostMapping("/client/document/upload")
    public String uploadClientDocument(@RequestParam MultipartFile file,
                                       @RequestParam(required = false, defaultValue = "") String caseNumber,
                                       @RequestParam(required = false, defaultValue = "Document") String title,
                                       @RequestParam(required = false, defaultValue = "Document") String documentType,
                                       HttpSession session) throws IOException {
        Client client = (Client) session.getAttribute("loggedInClient");
        if (client == null) return "redirect:/loginr";
        saveUploadedFile(file, client.getUsername(), caseNumber, title, documentType);
        return "redirect:/clientdocumentsr?uploaded=true";
    }

    @GetMapping("/Clientprofile")
    public String clientProfile(Model model, HttpSession session) {
        Client logged = (Client) session.getAttribute("loggedInClient");
        if (logged == null) return "redirect:/loginr";
        Client client = clientService.findByUsername(logged.getUsername());
        if (client == null) return "redirect:/loginr";
        session.setAttribute("loggedInClient", client);
        model.addAttribute("client", client);
        model.addAttribute("lawyer", findLawyerForClient(client));
        return "Clientprofile";
    }

    @PostMapping("/client/profile/update")
    public String updateClientProfile(@RequestParam String firstName,
                                      @RequestParam String lastName,
                                      @RequestParam String email,
                                      @RequestParam String phone,
                                      @RequestParam String address,
                                      @RequestParam(required=false, defaultValue="") String dateOfBirth,
                                      @RequestParam(required=false, defaultValue="") String passkey,
                                      @RequestParam(required=false, defaultValue="") String profileImageUrl,
                                      @RequestParam(required=false) MultipartFile profileImage,
                                      HttpSession session) {
        Client client = (Client) session.getAttribute("loggedInClient");
        if (client == null) return "redirect:/loginr";
        client.setFirstName(firstName);
        client.setLastName(lastName);
        client.setEmail(email);
        client.setPhone(phone);
        client.setAddress(address);
        client.setDateOfBirth(dateOfBirth);
        if (passkey != null && !passkey.trim().isBlank()) {
            client.setPasskey(passkey.trim());
        }
        try {
            if (profileImage != null && !profileImage.isEmpty()) {
                client.setProfileImageUrl(toDataUrl(profileImage));
            } else if (profileImageUrl != null && !profileImageUrl.isBlank()) {
                client.setProfileImageUrl(profileImageUrl.trim());
            }
        } catch (IOException ex) {
            return "redirect:/Clientprofile?imageError=true";
        }
        clientService.saveClient(client);
        session.setAttribute("loggedInClient", client);
        return "redirect:/Clientprofile?saved=true";
    }

    @PostMapping("/client/profile/passkey")
    public String updateClientProfilePasskey(@RequestParam String passkey, HttpSession session) {
        Client logged = (Client) session.getAttribute("loggedInClient");
        if (logged == null) return "redirect:/loginr";
        String cleanPasskey = passkey == null ? "" : passkey.trim();
        if (cleanPasskey.isBlank()) {
            return "redirect:/Clientprofile?passkeyError=required";
        }
        Client client = clientService.findByUsername(logged.getUsername());
        if (client == null) return "redirect:/loginr";
        client.setPasskey(cleanPasskey);
        clientService.saveClient(client);
        session.setAttribute("loggedInClient", client);
        return "redirect:/Clientprofile?passkeyUpdated=true";
    }

    @PostMapping("/client/password/update")
    public String updateClientPassword(@RequestParam(required = false) String currentPass,
                                       @RequestParam(required = false) String newPass,
                                       @RequestParam(required = false) String confirmPass,
                                       HttpSession session) {
        Client logged = (Client) session.getAttribute("loggedInClient");
        if (logged == null || logged.getUsername() == null) return "redirect:/loginr";

        String current = currentPass == null ? "" : currentPass.trim();
        String next = newPass == null ? "" : newPass.trim();
        String confirm = confirmPass == null ? "" : confirmPass.trim();

        Client client = clientService.findByUsername(logged.getUsername());
        if (client == null || client.getPassword() == null
                || current.isBlank() || next.isBlank() || confirm.isBlank()
                || !client.getPassword().equals(current)
                || !next.equals(confirm)) {
            return "redirect:/Clientprofile?passwordError=true";
        }

        client.setPassword(next);
        Client saved = clientService.saveClient(client);
        session.setAttribute("loggedInClient", saved);
        return "redirect:/Clientprofile?passwordUpdated=true";
    }

    // ===== SIMPLE SEPARATE PASSWORD RESET: ADMIN/LAWYER =====
    @GetMapping("/admin-forgot")
    public String adminForgot() { return "adminforgot"; }

    @GetMapping("/client-forgot")
    public String clientForgot() { return "clientforgot"; }

    @PostMapping("/admin-forgot/verify-details")
    @ResponseBody
    @Transactional
    public Map<String, Object> verifyLawyerForgotDetails(@RequestParam String username,
                                                           @RequestParam String passkey,
                                                           HttpSession session) {
        Map<String, Object> result = new HashMap<>();
        String cleanUsername = username == null ? "" : username.trim();
        String cleanPasskey = passkey == null ? "" : passkey.trim();
        if (cleanUsername.isBlank() || cleanPasskey.isBlank()) {
            result.put("ok", false);
            result.put("message", "Enter your username and passkey.");
            return result;
        }
        Lawyer lawyer = lawyerService.findByUsername(cleanUsername);
        if (lawyer == null || lawyer.getPasskey() == null || !lawyer.getPasskey().equals(cleanPasskey)) {
            result.put("ok", false);
            result.put("message", "Username or Passkey does not match your Lawyer profile.");
            return result;
        }
        session.setAttribute("lawyerForgotUsername", lawyer.getUsername());
        session.setAttribute("lawyerForgotVerified", true);
        result.put("ok", true);
        result.put("message", "Details verified. Create your new password.");
        return result;
    }

    @PostMapping("/admin-forgot/create-password")
    @ResponseBody
    @Transactional
    public Map<String, Object> createLawyerForgotPassword(@RequestParam String newPassword,
                                                            @RequestParam String confirmPassword,
                                                            HttpSession session) {
        Map<String, Object> result = new HashMap<>();
        String username = (String) session.getAttribute("lawyerForgotUsername");
        Boolean verified = (Boolean) session.getAttribute("lawyerForgotVerified");
        if (username == null || !Boolean.TRUE.equals(verified)) {
            result.put("ok", false);
            result.put("message", "Verify your username and passkey first.");
            return result;
        }
        if (newPassword == null || newPassword.isEmpty()) {
            result.put("ok", false);
            result.put("message", "Enter a new password.");
            return result;
        }
        if (!newPassword.equals(confirmPassword)) {
            result.put("ok", false);
            result.put("message", "Passwords do not match.");
            return result;
        }
        Lawyer lawyer = lawyerService.findByUsername(username);
        if (lawyer == null) {
            result.put("ok", false);
            result.put("message", "Lawyer account not found.");
            return result;
        }
        lawyer.setPassword(newPassword);
        lawyerService.saveLawyer(lawyer);
        session.removeAttribute("lawyerForgotUsername");
        session.removeAttribute("lawyerForgotVerified");
        result.put("ok", true);
        result.put("message", "Password created successfully. Redirecting to login...");
        result.put("redirect", "/loginr?reset=success");
        return result;
    }

    @PostMapping("/client-forgot/verify-details")
    @ResponseBody
    @Transactional
    public Map<String, Object> verifyClientForgotDetails(@RequestParam String username,
                                                           @RequestParam String passkey,
                                                           HttpSession session) {
        Map<String, Object> result = new HashMap<>();
        String cleanUsername = username == null ? "" : username.trim();
        String cleanPasskey = passkey == null ? "" : passkey.trim();
        if (cleanUsername.isBlank() || cleanPasskey.isBlank()) {
            result.put("ok", false);
            result.put("message", "Enter your username and passkey.");
            return result;
        }
        Client client = clientService.findByUsername(cleanUsername);
        if (client == null || client.getPasskey() == null || !client.getPasskey().equals(cleanPasskey)) {
            result.put("ok", false);
            result.put("message", "Username or Passkey does not match your Client profile.");
            return result;
        }
        session.setAttribute("clientForgotUsername", client.getUsername());
        session.setAttribute("clientForgotVerified", true);
        result.put("ok", true);
        result.put("message", "Details verified. Create your new password.");
        return result;
    }

    @PostMapping("/client-forgot/create-password")
    @ResponseBody
    @Transactional
    public Map<String, Object> createClientForgotPassword(@RequestParam String newPassword,
                                                           @RequestParam String confirmPassword,
                                                           HttpSession session) {
        Map<String, Object> result = new HashMap<>();
        String username = (String) session.getAttribute("clientForgotUsername");
        Boolean verified = (Boolean) session.getAttribute("clientForgotVerified");
        if (username == null || !Boolean.TRUE.equals(verified)) {
            result.put("ok", false);
            result.put("message", "Verify your username and passkey first.");
            return result;
        }
        if (newPassword == null || newPassword.isEmpty()) {
            result.put("ok", false);
            result.put("message", "Enter a new password.");
            return result;
        }
        if (!newPassword.equals(confirmPassword)) {
            result.put("ok", false);
            result.put("message", "Passwords do not match.");
            return result;
        }
        Client client = clientService.findByUsername(username);
        if (client == null) {
            result.put("ok", false);
            result.put("message", "Client account not found.");
            return result;
        }
        client.setPassword(newPassword);
        clientService.saveClient(client);
        session.removeAttribute("clientForgotUsername");
        session.removeAttribute("clientForgotVerified");
        result.put("ok", true);
        result.put("message", "Password created successfully. Redirecting to login...");
        result.put("redirect", "/loginr?reset=success");
        return result;
    }

    @PostMapping("/admin-forgot/send-otp")
    @ResponseBody
    @Transactional
    public Map<String, Object> sendAdminForgotOtp(@RequestParam(required = false) String identifier,
                                                    @RequestParam(required = false) String email,
                                                    HttpSession session) {
        return sendForgotOtpForRole(identifier != null ? identifier : email, "lawyer", session);
    }

    @PostMapping("/client-forgot/send-otp")
    @ResponseBody
    @Transactional
    public Map<String, Object> sendClientForgotOtp(@RequestParam(required = false) String identifier,
                                                     @RequestParam(required = false) String email,
                                                     HttpSession session) {
        return sendForgotOtpForRole(identifier != null ? identifier : email, "client", session);
    }

    /**
     * Accepts either the registered email address OR the registered phone number
     * as the identifier. The account is looked up by whichever matches, and the
     * OTP is always delivered to the account's registered email (guaranteed
     * working channel via Gmail SMTP). If Twilio SMS is configured
     * (COURTSYNC_TWILIO_* env vars), the OTP is additionally sent by SMS to the
     * registered phone number as a bonus delivery channel.
     */
    private Map<String, Object> sendForgotOtpForRole(String identifier, String role, HttpSession session) {
        Map<String, Object> result = new HashMap<>();
        identifier = identifier == null ? "" : identifier.trim();
        if (identifier.isBlank()) { result.put("ok", false); result.put("message", "Enter your registered email or phone number."); return result; }

        boolean lookupByEmail = identifier.contains("@");

        String username = null;
        String name = null;
        String registeredEmail = null;
        String registeredPhone = null;

        if ("client".equals(role)) {
            Client client = lookupByEmail ? clientService.findByEmail(identifier) : findClientByPhone(identifier);
            if (client == null) { result.put("ok", false); result.put("message", "No Client account found with this " + (lookupByEmail ? "email." : "phone number.")); return result; }
            username = client.getUsername(); name = client.getFirstName();
            registeredEmail = client.getEmail(); registeredPhone = client.getPhone();
        } else {
            Lawyer lawyer = lookupByEmail ? lawyerService.findByEmail(identifier) : findLawyerByPhone(identifier);
            if (lawyer == null) { result.put("ok", false); result.put("message", "No Admin account found with this " + (lookupByEmail ? "email." : "phone number.")); return result; }
            username = lawyer.getUsername(); name = lawyer.getFirstName();
            registeredEmail = lawyer.getEmail(); registeredPhone = lawyer.getPhone();
        }

        if (registeredEmail == null || registeredEmail.isBlank()) {
            result.put("ok", false);
            result.put("message", "This account has no registered email on file, so an OTP cannot be sent.");
            return result;
        }

        String otp = String.format("%06d", new java.security.SecureRandom().nextInt(1_000_000));
        PasswordResetToken token = new PasswordResetToken();
        token.setUsername(username);
        token.setRole(role);
        token.setOtpHash(sha256(otp));
        token.setCreatedAt(LocalDateTime.now());
        token.setExpiresAt(LocalDateTime.now().plusMinutes(10));
        token.setVerified(false);
        token.setAttempts(0);
        passwordResetTokenRepository.deleteByUsernameAndRole(username, role);
        passwordResetTokenRepository.save(token);

        try {
            passwordResetMailService.sendOtp(registeredEmail, name, otp);
        } catch (Exception ex) {
            passwordResetTokenRepository.deleteByUsernameAndRole(username, role);
            result.put("ok", false);
            result.put("message", "OTP email could not be sent. Please check the Brevo SMTP settings configured by the application administrator.");
            return result;
        }

        boolean smsSent = false;
        try {
            smsSent = passwordResetSmsService.sendOtp(registeredPhone, name, otp);
        } catch (Exception ignored) {
            // SMS is a bonus channel only; email delivery above already succeeded.
        }

        session.setAttribute("passwordResetUsername", username);
        session.setAttribute("passwordResetRole", role);
        session.setAttribute("passwordResetVerified", false);
        result.put("ok", true);
        result.put("message", smsSent ? "OTP sent to your registered email and mobile number."
                                       : "OTP sent to your registered email address.");
        result.put("maskedEmail", maskEmail(registeredEmail));
        return result;
    }

    private Client findClientByPhone(String phone) {
        String target = normalizePhoneDigits(phone);
        if (target == null) return null;
        for (Client c : clientService.getAllClients()) {
            if (target.equals(normalizePhoneDigits(c.getPhone()))) return c;
        }
        return null;
    }

    private Lawyer findLawyerByPhone(String phone) {
        String target = normalizePhoneDigits(phone);
        if (target == null) return null;
        for (Lawyer l : lawyerService.findAll()) {
            if (target.equals(normalizePhoneDigits(l.getPhone()))) return l;
        }
        return null;
    }

    /** Normalizes any phone number to its last 10 digits so formats like +91XXXXXXXXXX, 0-prefixed, or spaced numbers all match. */
    private String normalizePhoneDigits(String phone) {
        if (phone == null) return null;
        String digits = phone.replaceAll("\\D", "");
        if (digits.length() < 10) return null;
        return digits.substring(digits.length() - 10);
    }

    @PostMapping("/forgot/verify-otp")
    @ResponseBody
    @Transactional
    public Map<String, Object> verifyForgotOtp(@RequestParam String otp, HttpSession session) {
        Map<String, Object> result = new HashMap<>();
        String username = (String) session.getAttribute("passwordResetUsername");
        String role = (String) session.getAttribute("passwordResetRole");
        if (username == null || role == null) { result.put("ok", false); result.put("message", "Start password recovery again."); return result; }
        PasswordResetToken token = passwordResetTokenRepository.findTopByUsernameAndRoleOrderByCreatedAtDesc(username, role).orElse(null);
        if (token == null || token.getExpiresAt().isBefore(LocalDateTime.now())) { result.put("ok", false); result.put("message", "OTP expired. Request a new OTP."); return result; }
        if (token.getAttempts() >= 5) { result.put("ok", false); result.put("message", "Too many incorrect attempts. Request a new OTP."); return result; }
        if (!sha256(otp == null ? "" : otp.trim()).equals(token.getOtpHash())) {
            token.setAttempts(token.getAttempts() + 1); passwordResetTokenRepository.save(token);
            result.put("ok", false); result.put("message", "Invalid OTP."); return result;
        }
        token.setVerified(true); passwordResetTokenRepository.save(token);
        session.setAttribute("passwordResetVerified", true);
        result.put("ok", true); result.put("message", "OTP verified. Create your new password.");
        return result;
    }

    @PostMapping("/forgot/create-password")
    @ResponseBody
    @Transactional
    public Map<String, Object> createForgotPassword(@RequestParam String newPassword,
                                                       @RequestParam String confirmPassword,
                                                       HttpSession session) {
        Map<String, Object> result = new HashMap<>();
        String username = (String) session.getAttribute("passwordResetUsername");
        String role = (String) session.getAttribute("passwordResetRole");
        Boolean verified = (Boolean) session.getAttribute("passwordResetVerified");
        if (username == null || role == null || !Boolean.TRUE.equals(verified)) { result.put("ok", false); result.put("message", "Verify the OTP first."); return result; }
        if (newPassword == null || newPassword.length() < 6) { result.put("ok", false); result.put("message", "Password must contain at least 6 characters."); return result; }
        if (!newPassword.equals(confirmPassword)) { result.put("ok", false); result.put("message", "Passwords do not match."); return result; }
        PasswordResetToken token = passwordResetTokenRepository.findTopByUsernameAndRoleOrderByCreatedAtDesc(username, role).orElse(null);
        if (token == null || !token.isVerified() || token.getExpiresAt().isBefore(LocalDateTime.now())) { result.put("ok", false); result.put("message", "OTP expired. Request a new OTP."); return result; }

        if ("client".equals(role)) {
            Client client = clientService.findByUsername(username);
            if (client == null) { result.put("ok", false); result.put("message", "Client account not found."); return result; }
            client.setPassword(newPassword); clientService.saveClient(client);
        } else {
            Lawyer lawyer = lawyerService.findByUsername(username);
            if (lawyer == null) { result.put("ok", false); result.put("message", "Admin account not found."); return result; }
            lawyer.setPassword(newPassword); lawyerService.saveLawyer(lawyer);
        }
        passwordResetTokenRepository.deleteByUsernameAndRole(username, role);
        session.removeAttribute("passwordResetUsername"); session.removeAttribute("passwordResetRole"); session.removeAttribute("passwordResetVerified");
        result.put("ok", true); result.put("message", "Password created successfully."); result.put("redirect", "/loginr?reset=success");
        return result;
    }

    private boolean matchesIdentifier(String value, String email, String phone) {
        String v = value == null ? "" : value.trim();
        if (email != null && v.equalsIgnoreCase(email.trim())) return true;
        String a = v.replaceAll("\\D", "");
        String b = phone == null ? "" : phone.replaceAll("\\D", "");
        return !a.isBlank() && !b.isBlank() && (a.equals(b) || (a.length() >= 10 && b.length() >= 10 && a.substring(a.length()-10).equals(b.substring(b.length()-10))));
    }

    private String maskEmail(String email) {
        if (email == null || !email.contains("@")) return "your registered email";
        String[] p = email.split("@", 2); String local = p[0];
        String masked = local.length() <= 2 ? "*" : local.substring(0, 1) + "***" + local.substring(local.length()-1);
        return masked + "@" + p[1];
    }

    private String sha256(String value) {
        try {
            MessageDigest md = MessageDigest.getInstance("SHA-256");
            byte[] bytes = md.digest(value.getBytes(java.nio.charset.StandardCharsets.UTF_8));
            StringBuilder sb = new StringBuilder();
            for (byte b : bytes) sb.append(String.format("%02x", b));
            return sb.toString();
        } catch (NoSuchAlgorithmException e) {
            throw new IllegalStateException("SHA-256 is unavailable", e);
        }
    }

    @GetMapping("/Contactlawyer")
    public String contactLawyer(Model model, HttpSession session) {
        Client client = (Client) session.getAttribute("loggedInClient");
        if (client == null) return "redirect:/loginr";
        model.addAttribute("client", client);
        model.addAttribute("lawyer", findLawyerForClient(client));
        return "Contactlawyer";
    }

    private Lawyer findLawyerForClient(Client client) {
        if (client != null && client.getLawyerUsername() != null && !client.getLawyerUsername().isBlank()) {
            Lawyer l = lawyerService.findByUsername(client.getLawyerUsername());
            if (l != null) return l;
        }
        List<Lawyer> lawyers = lawyerService.findAll();
        return lawyers.isEmpty() ? null : lawyers.get(0);
    }

    /* ================= PUBLIC RESOURCES ================= */

    // These resources are intentionally public so the same pages can be
    // opened by Admin, Client, or directly from the Home page without login.
    @GetMapping("/help-center")
    public String helpCenter() {
        return "helpcenter";
    }

    @GetMapping("/documentation")
    public String documentation() {
        return "documentation";
    }

    @GetMapping("/privacy-policy")
    public String privacyPolicy() {
        return "privacy";
    }

    @GetMapping("/terms-of-service")
    public String termsOfService() {
        return "termsofservice";
    }

    // Backward-compatible aliases used by older pages.
    @GetMapping("/admin-help")
    public String adminHelp() { return "adminhelp"; }

    @GetMapping("/admin-privacy")
    public String adminPrivacy() { return "adminprivacy"; }

    @GetMapping("/client-help")
    public String clientHelp() { return "helpcenter"; }

    @GetMapping("/client-privacy")
    public String clientPrivacy() { return "privacy"; }

    @GetMapping("/forgot")
    public String forgot() { return "forgot"; }

    /* ================= FILES ================= */

    private void saveUploadedFile(MultipartFile file, String clientUsername, String caseNumber) throws IOException {
        saveUploadedFile(file, clientUsername, caseNumber, file == null ? "Document" : file.getOriginalFilename(), "Evidence");
    }

    private void saveUploadedFile(MultipartFile file, String clientUsername, String caseNumber, String title, String documentType) throws IOException {
        if (file == null || file.isEmpty()) return;
        Path root = Path.of(uploadDir).toAbsolutePath().normalize();
        Files.createDirectories(root);
        String safeOriginal = StringUtils.cleanPath(file.getOriginalFilename() == null ? "document" : file.getOriginalFilename());
        String stored = UUID.randomUUID() + "_" + safeOriginal;
        Path destination = root.resolve(stored).normalize();
        if (!destination.startsWith(root)) throw new IOException("Invalid file path");
        file.transferTo(destination);

        Document document = new Document();
        document.setFileName(safeOriginal);
        document.setContentType(file.getContentType());
        document.setFilePath(destination.toString());
        document.setClientUsername(clientUsername);
        document.setCaseNumber(caseNumber);
        document.setTitle(title);
        document.setDocumentType(documentType);
        document.setUploadedAt(LocalDateTime.now());
        documentService.save(document);
    }

    @GetMapping("/document/view/{id}")
    public String documentViewer(@PathVariable Long id, Model model, HttpSession session) {
        Document document = documentService.findAll().stream()
                .filter(d -> id.equals(d.getId()))
                .findFirst().orElse(null);
        if (document == null) return "redirect:/clientdocumentsr";
        if (!canAccessDocument(document, session)) return "redirect:/loginr";
        model.addAttribute("document", document);
        model.addAttribute("documentUrl", "/document/raw/" + id);
        model.addAttribute("backUrl", session.getAttribute("loggedInLawyer") != null ? "/adminreportr" : "/clientdocumentsr");
        return "documentviewer";
    }


    @GetMapping("/document/view")
    public String documentViewerByQuery(@RequestParam Long id, Model model, HttpSession session) {
        return documentViewer(id, model, session);
    }

    @GetMapping("/document/download")
    public ResponseEntity<Resource> downloadDocumentByQuery(@RequestParam Long id, HttpSession session) {
        return downloadDocument(id, session);
    }

    @GetMapping("/document/raw/{id}")
    public ResponseEntity<Resource> rawDocument(@PathVariable Long id, HttpSession session) {
        Document document = documentService.findAll().stream()
                .filter(d -> id.equals(d.getId()))
                .findFirst().orElse(null);
        if (document == null || !canAccessDocument(document, session)) return ResponseEntity.status(403).build();
        Resource resource = new FileSystemResource(document.getFilePath());
        if (!resource.exists()) return ResponseEntity.notFound().build();
        String contentType = document.getContentType();
        if (contentType == null || contentType.isBlank()) contentType = "application/octet-stream";
        return ResponseEntity.ok()
                .header(HttpHeaders.CONTENT_TYPE, contentType)
                .header(HttpHeaders.CONTENT_DISPOSITION, "inline; filename=\"" + document.getFileName().replace("\"", "") + "\"")
                .body(resource);
    }

    private boolean canAccessDocument(Document document, HttpSession session) {
        Object client = session.getAttribute("loggedInClient");
        if (client instanceof Client c) return c.getUsername().equals(document.getClientUsername());
        return session.getAttribute("loggedInLawyer") != null;
    }

    @GetMapping("/document/download/{id}")
    public ResponseEntity<Resource> downloadDocument(@PathVariable Long id, HttpSession session) {
        Document document = documentService.findAll().stream().filter(d -> id.equals(d.getId())).findFirst().orElse(null);
        if (document == null) return ResponseEntity.notFound().build();
        Object logged = session.getAttribute("loggedInClient");
        if (logged instanceof Client client && !client.getUsername().equals(document.getClientUsername())) {
            return ResponseEntity.status(403).build();
        }
        Resource resource = new FileSystemResource(document.getFilePath());
        if (!resource.exists()) return ResponseEntity.notFound().build();
        return ResponseEntity.ok()
                .header(HttpHeaders.CONTENT_DISPOSITION, "attachment; filename=\"" + document.getFileName().replace("\"", "") + "\"")
                .body(resource);
    }

    private String toDataUrl(MultipartFile file) throws IOException {
        String contentType = file.getContentType();
        if (contentType == null || !contentType.startsWith("image/")) {
            throw new IOException("Only image files are allowed");
        }
        // Do not impose a controller-level 5 MB limit; the multipart limits in
        // application.properties are the only request-size guard.
        return "data:" + contentType + ";base64," + Base64.getEncoder().encodeToString(file.getBytes());
    }

    private LocalDate parseDate(String value) {
        if (value == null || value.isBlank()) return null;
        return LocalDate.parse(value);
    }
    @GetMapping("/support-email")
    public String supportEmail() {
        return "redirect:mailto:support@courtsync.com";
    }


}