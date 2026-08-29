package com.example.home.model;

import jakarta.persistence.*;
import java.time.LocalDate;
import java.time.Period;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

@Entity
@Table(name = "lawyer")
public class Lawyer {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(nullable = false)
    private String firstName;

    private String lastName;
    private String username;
    private String email;
    private String phone;
    @Column(name = "date_of_birth")
    private String dateOfBirth;
    private String password;
    @Column(name = "passkey")
    private String passkey;
    private String officeAddress;
    private String barCouncilNo;
    private String shortBio;
    private String experience;

    @Column(name = "experience_start_date")
    private LocalDate experienceStartDate;
    private String practiceAreas;
    private String officeHours;
    private String officeDays;
    @Column(length = 2000)
    private String about;
    @Lob
    @Column(columnDefinition = "LONGTEXT")
    private String profileImageUrl;

    public Lawyer() {}

    public Long getId() { return id; }
    public void setId(Long id) { this.id = id; }
    public String getFirstName() { return firstName; }
    public void setFirstName(String firstName) { this.firstName = firstName; }
    public String getLastName() { return lastName; }
    public void setLastName(String lastName) { this.lastName = lastName; }
    public String getUsername() { return username; }
    public void setUsername(String username) { this.username = username; }
    public String getEmail() { return email; }
    public void setEmail(String email) { this.email = email; }
    public String getPhone() { return phone; }
    public void setPhone(String phone) { this.phone = phone; }
    public String getDateOfBirth() { return dateOfBirth; }
    public void setDateOfBirth(String dateOfBirth) { this.dateOfBirth = dateOfBirth; }
    public String getPassword() { return password; }
    public void setPassword(String password) { this.password = password; }
    public String getPasskey() { return passkey; }
    public void setPasskey(String passkey) { this.passkey = passkey; }
    public String getOfficeAddress() { return officeAddress; }
    public void setOfficeAddress(String officeAddress) { this.officeAddress = officeAddress; }
    public String getBarCouncilNo() { return barCouncilNo; }
    public void setBarCouncilNo(String barCouncilNo) { this.barCouncilNo = barCouncilNo; }
    public String getShortBio() { return shortBio; }
    public void setShortBio(String shortBio) { this.shortBio = shortBio; }
    public String getExperience() {
        if (experience == null || experience.isBlank()) return experience;
        if (experienceStartDate == null) return experience;
        Matcher matcher = Pattern.compile("\\d+").matcher(experience);
        if (!matcher.find()) return experience;
        try {
            int baseYears = Integer.parseInt(matcher.group());
            int elapsedYears = Math.max(0, Period.between(experienceStartDate, LocalDate.now()).getYears());
            int years = baseYears + elapsedYears;
            String trimmed = experience.trim();
            if (trimmed.matches(".*[Yy]ears?.*")) return years + (years == 1 ? " Year" : " Years");
            if (trimmed.matches(".*[Yy]r\\.?\\s*$")) return years + (years == 1 ? " Yr" : " Yrs");
            return String.valueOf(years) + " Years";
        } catch (NumberFormatException ex) {
            return experience;
        }
    }
    public void setExperience(String experience) { this.experience = experience; }
    public LocalDate getExperienceStartDate() { return experienceStartDate; }
    public void setExperienceStartDate(LocalDate experienceStartDate) { this.experienceStartDate = experienceStartDate; }
    public String getPracticeAreas() { return practiceAreas; }
    public void setPracticeAreas(String practiceAreas) { this.practiceAreas = practiceAreas; }
    public String getOfficeHours() { return officeHours; }
    public void setOfficeHours(String officeHours) { this.officeHours = officeHours; }
    public String getOfficeDays() { return officeDays; }
    public void setOfficeDays(String officeDays) { this.officeDays = officeDays; }
    public String getAbout() { return about; }
    public void setAbout(String about) { this.about = about; }
    public String getProfileImageUrl() { return profileImageUrl; }
    public void setProfileImageUrl(String profileImageUrl) { this.profileImageUrl = profileImageUrl; }
}
