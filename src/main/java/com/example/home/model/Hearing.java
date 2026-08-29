package com.example.home.model;

import jakarta.persistence.*;
import java.time.LocalDateTime;

@Entity
@Table(name = "hearing")
public class Hearing {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    private String caseNumber;
    private String clientName;
    private String clientUsername;
    private String court;
    private String judge;
    private String courtroom;
    private LocalDateTime hearingDateTime;
    private String status;
    private String notes;

    // Legacy/detail columns kept synchronized for older CourtSync databases.
    @Column(name = "hearing_date")
    private String hearingDate;

    @Column(name = "hearing_time")
    private String hearingTime;

    @Column(name = "hearing_type")
    private String hearingType;

    public Hearing() {}

    public Long getId() { return id; }
    public void setId(Long id) { this.id = id; }
    public String getCaseNumber() { return caseNumber; }
    public void setCaseNumber(String caseNumber) { this.caseNumber = caseNumber; }
    public String getClientName() { return clientName; }
    public void setClientName(String clientName) { this.clientName = clientName; }
    public String getClientUsername() { return clientUsername; }
    public void setClientUsername(String clientUsername) { this.clientUsername = clientUsername; }
    public String getCourt() { return court; }
    public void setCourt(String court) { this.court = court; }
    public String getJudge() { return judge; }
    public void setJudge(String judge) { this.judge = judge; }
    public String getCourtroom() { return courtroom; }
    public void setCourtroom(String courtroom) { this.courtroom = courtroom; }
    public LocalDateTime getHearingDateTime() { return hearingDateTime; }
    public void setHearingDateTime(LocalDateTime hearingDateTime) { this.hearingDateTime = hearingDateTime; }
    public String getStatus() { return status; }
    public void setStatus(String status) { this.status = status; }
    public String getNotes() { return notes; }
    public void setNotes(String notes) { this.notes = notes; }

    public String getHearingDate() { return hearingDate; }
    public void setHearingDate(String hearingDate) { this.hearingDate = hearingDate; }
    public String getHearingTime() { return hearingTime; }
    public void setHearingTime(String hearingTime) { this.hearingTime = hearingTime; }
    public String getHearingType() { return hearingType; }
    public void setHearingType(String hearingType) { this.hearingType = hearingType; }
}
