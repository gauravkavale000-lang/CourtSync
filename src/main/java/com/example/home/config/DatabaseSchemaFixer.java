package com.example.home.config;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.boot.context.event.ApplicationReadyEvent;
import org.springframework.context.event.EventListener;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Component;

/** Ensures old databases can store Base64 profile photos without changing existing data. */
@Component
public class DatabaseSchemaFixer {
    private static final Logger log = LoggerFactory.getLogger(DatabaseSchemaFixer.class);
    private final JdbcTemplate jdbcTemplate;

    public DatabaseSchemaFixer(JdbcTemplate jdbcTemplate) {
        this.jdbcTemplate = jdbcTemplate;
    }

    @EventListener(ApplicationReadyEvent.class)
    public void fixProfileImageColumns() {
        alterProfileImageColumn("lawyer");
        alterProfileImageColumn("client");
        ensureClientTable();
        ensureLawyerTable();
        addPasskeyColumn("lawyer");
        addColumnIfMissing("lawyer", "experience_start_date", "DATE");
        addPasskeyColumn("client");
        ensureClientColumns();
        ensureLawyerColumns();
        fixNotificationSchema();
    }

    private void ensureClientTable() {
        try {
            jdbcTemplate.execute("""
                CREATE TABLE IF NOT EXISTS `client` (
                    `id` BIGINT NOT NULL AUTO_INCREMENT,
                    `first_name` VARCHAR(255),
                    `last_name` VARCHAR(255),
                    `username` VARCHAR(255),
                    `email` VARCHAR(255),
                    `phone` VARCHAR(255),
                    `address` VARCHAR(255),
                    `password` VARCHAR(255),
                    `passkey` VARCHAR(255),
                    `role` VARCHAR(255),
                    `lawyer_username` VARCHAR(255),
                    `date_of_birth` VARCHAR(255),
                    `profile_image_url` LONGTEXT,
                    PRIMARY KEY (`id`)
                ) ENGINE=InnoDB
            """);
            log.info("CourtSync: client table is ready");
        } catch (Exception ex) {
            log.warn("CourtSync: client table setup skipped: {}", ex.getMessage());
        }
    }

    private void ensureLawyerTable() {
        try {
            jdbcTemplate.execute("""
                CREATE TABLE IF NOT EXISTS `lawyer` (
                    `id` BIGINT NOT NULL AUTO_INCREMENT,
                    `first_name` VARCHAR(255) NOT NULL,
                    `last_name` VARCHAR(255),
                    `username` VARCHAR(255),
                    `email` VARCHAR(255),
                    `phone` VARCHAR(255),
                    `date_of_birth` VARCHAR(255),
                    `password` VARCHAR(255),
                    `passkey` VARCHAR(255),
                    `office_address` VARCHAR(255),
                    `bar_council_no` VARCHAR(255),
                    `short_bio` VARCHAR(255),
                    `experience` VARCHAR(255),
                    `experience_start_date` DATE,
                    `practice_areas` VARCHAR(1000),
                    `office_hours` VARCHAR(255),
                    `office_days` VARCHAR(255),
                    `about` VARCHAR(2000),
                    `profile_image_url` LONGTEXT,
                    PRIMARY KEY (`id`)
                ) ENGINE=InnoDB
            """);
            log.info("CourtSync: lawyer table is ready");
        } catch (Exception ex) {
            log.warn("CourtSync: lawyer table setup skipped: {}", ex.getMessage());
        }
    }

    private void ensureClientColumns() {
        addColumnIfMissing("client", "first_name", "VARCHAR(255)");
        addColumnIfMissing("client", "last_name", "VARCHAR(255)");
        addColumnIfMissing("client", "username", "VARCHAR(255)");
        addColumnIfMissing("client", "email", "VARCHAR(255)");
        addColumnIfMissing("client", "phone", "VARCHAR(255)");
        addColumnIfMissing("client", "address", "VARCHAR(255)");
        addColumnIfMissing("client", "password", "VARCHAR(255)");
        addColumnIfMissing("client", "passkey", "VARCHAR(255)");
        addColumnIfMissing("client", "role", "VARCHAR(255)");
        addColumnIfMissing("client", "lawyer_username", "VARCHAR(255)");
        addColumnIfMissing("client", "date_of_birth", "VARCHAR(255)");
        addColumnIfMissing("client", "profile_image_url", "LONGTEXT");
    }

    private void ensureLawyerColumns() {
        addColumnIfMissing("lawyer", "first_name", "VARCHAR(255)");
        addColumnIfMissing("lawyer", "last_name", "VARCHAR(255)");
        addColumnIfMissing("lawyer", "username", "VARCHAR(255)");
        addColumnIfMissing("lawyer", "email", "VARCHAR(255)");
        addColumnIfMissing("lawyer", "phone", "VARCHAR(255)");
        addColumnIfMissing("lawyer", "date_of_birth", "VARCHAR(255)");
        addColumnIfMissing("lawyer", "password", "VARCHAR(255)");
        addColumnIfMissing("lawyer", "passkey", "VARCHAR(255)");
        addColumnIfMissing("lawyer", "office_address", "VARCHAR(255)");
        addColumnIfMissing("lawyer", "bar_council_no", "VARCHAR(255)");
        addColumnIfMissing("lawyer", "short_bio", "VARCHAR(255)");
        addColumnIfMissing("lawyer", "experience", "VARCHAR(255)");
        addColumnIfMissing("lawyer", "practice_areas", "VARCHAR(1000)");
        addColumnIfMissing("lawyer", "office_hours", "VARCHAR(255)");
        addColumnIfMissing("lawyer", "office_days", "VARCHAR(255)");
        addColumnIfMissing("lawyer", "about", "VARCHAR(2000)");
        addColumnIfMissing("lawyer", "profile_image_url", "LONGTEXT");
    }

    private void addColumnIfMissing(String table, String column, String definition) {
        try {
            Integer count = jdbcTemplate.queryForObject(
                    "SELECT COUNT(*) FROM information_schema.columns " +
                    "WHERE table_schema = DATABASE() AND table_name = ? AND column_name = ?",
                    Integer.class, table, column);
            if (count == null || count == 0) {
                jdbcTemplate.execute("ALTER TABLE `" + table + "` ADD COLUMN `" + column + "` " + definition);
                log.info("CourtSync: {}.{} column added", table, column);
            }
        } catch (Exception ex) {
            log.warn("CourtSync: {}.{} schema update skipped: {}", table, column, ex.getMessage());
        }
    }

    private void fixNotificationSchema() {
        try {
            jdbcTemplate.execute("UPDATE `notification` SET `is_read` = b'0' WHERE `is_read` IS NULL");
            jdbcTemplate.execute("ALTER TABLE `notification` MODIFY COLUMN `is_read` BIT(1) NOT NULL DEFAULT b'0'");
            jdbcTemplate.execute("UPDATE `notification` SET `important` = b'0' WHERE `important` IS NULL");
            jdbcTemplate.execute("ALTER TABLE `notification` MODIFY COLUMN `important` BIT(1) NOT NULL DEFAULT b'0'");
            jdbcTemplate.execute("UPDATE `notification` SET `popup` = b'0' WHERE `popup` IS NULL");
            jdbcTemplate.execute("ALTER TABLE `notification` MODIFY COLUMN `popup` BIT(1) NOT NULL DEFAULT b'0'");
            log.info("CourtSync: notification boolean columns are normalized");
        } catch (Exception ex) {
            log.warn("CourtSync: notification schema update skipped: {}", ex.getMessage());
        }
    }

    private void addPasskeyColumn(String table) {
        try {
            Integer count = jdbcTemplate.queryForObject(
                    "SELECT COUNT(*) FROM information_schema.columns WHERE table_schema = DATABASE() AND table_name = ? AND column_name = 'passkey'",
                    Integer.class, table);
            if (count == null || count == 0) {
                jdbcTemplate.execute("ALTER TABLE `" + table + "` ADD COLUMN `passkey` VARCHAR(255) NULL");
                log.info("CourtSync: {}.passkey column added", table);
            }
        } catch (Exception ex) {
            log.warn("CourtSync: passkey schema update skipped for {}: {}", table, ex.getMessage());
        }
    }

    private void alterProfileImageColumn(String table) {
        try {
            jdbcTemplate.execute("ALTER TABLE `" + table + "` MODIFY COLUMN `profile_image_url` LONGTEXT NULL");
            log.info("CourtSync: {}.profile_image_url is LONGTEXT", table);
        } catch (Exception ex) {
            log.warn("CourtSync: profile image schema update skipped for {}: {}", table, ex.getMessage());
        }
    }
}
