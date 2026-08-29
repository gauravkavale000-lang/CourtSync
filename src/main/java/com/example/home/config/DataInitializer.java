package com.example.home.config;

import com.example.home.repository.LawyerRepository;
import org.springframework.boot.CommandLineRunner;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;

@Configuration
public class DataInitializer {

    @Bean
    CommandLineRunner removeLegacyAdmin(LawyerRepository repository) {
        return args -> {
            // CourtSync has a Lawyer account, not a default admin/admin account.
            repository.findByUsername("admin").ifPresent(repository::delete);
        };
    }
}
