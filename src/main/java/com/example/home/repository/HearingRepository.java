package com.example.home.repository;

import com.example.home.model.Hearing;
import org.springframework.data.jpa.repository.JpaRepository;
import java.time.LocalDateTime;
import java.util.List;

public interface HearingRepository extends JpaRepository<Hearing, Long> {
    List<Hearing> findAllByOrderByHearingDateTimeAsc();
    List<Hearing> findByClientUsernameOrderByHearingDateTimeAsc(String clientUsername);
    List<Hearing> findByClientUsernameIgnoreCaseOrderByHearingDateTimeAsc(String clientUsername);
    long countByHearingDateTimeAfter(LocalDateTime dateTime);
    Hearing findFirstByCaseNumberOrderByHearingDateTimeDesc(String caseNumber);
}
