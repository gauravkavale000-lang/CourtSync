CREATE DATABASE IF NOT EXISTS courtsync;
USE courtsync;

-- Hibernate creates/updates the remaining application tables, including client/lawyer passkey columns.
-- This notification definition matches Notification.java and is safe to use
-- for a fresh CourtSync database.

CREATE TABLE IF NOT EXISTS client (
    id BIGINT NOT NULL AUTO_INCREMENT,
    first_name VARCHAR(255),
    last_name VARCHAR(255),
    username VARCHAR(255),
    email VARCHAR(255),
    phone VARCHAR(255),
    address VARCHAR(255),
    password VARCHAR(255),
    passkey VARCHAR(255),
    role VARCHAR(255),
    lawyer_username VARCHAR(255),
    date_of_birth VARCHAR(255),
    profile_image_url LONGTEXT,
    PRIMARY KEY (id)
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS lawyer (
    id BIGINT NOT NULL AUTO_INCREMENT,
    first_name VARCHAR(255) NOT NULL,
    last_name VARCHAR(255),
    username VARCHAR(255),
    email VARCHAR(255),
    phone VARCHAR(255),
    date_of_birth VARCHAR(255),
    password VARCHAR(255),
    passkey VARCHAR(255),
    office_address VARCHAR(255),
    bar_council_no VARCHAR(255),
    short_bio VARCHAR(255),
    experience VARCHAR(255),
    experience_start_date DATE,
    about VARCHAR(2000),
    profile_image_url LONGTEXT,
    PRIMARY KEY (id)
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS notification (
    id BIGINT NOT NULL AUTO_INCREMENT,
    client_username VARCHAR(255) NULL,
    recipient_username VARCHAR(255) NULL,
    recipient_role VARCHAR(50) NULL,
    sender_username VARCHAR(255) NULL,
    message VARCHAR(5000) NULL,
    important BIT(1) NOT NULL DEFAULT b'0',
    created_at DATETIME(6) NULL,
    alert_key VARCHAR(255) NULL,
    kind VARCHAR(255) NULL,
    popup BIT(1) NOT NULL DEFAULT b'0',
    is_read BIT(1) NOT NULL DEFAULT b'0',
    PRIMARY KEY (id),
    UNIQUE KEY uk_notification_alert_key (alert_key),
    KEY idx_notification_client (client_username),
    KEY idx_notification_recipient (recipient_username),
    KEY idx_notification_sender (sender_username),
    KEY idx_notification_created (created_at)
);


CREATE TABLE IF NOT EXISTS password_reset_token (
    id BIGINT NOT NULL AUTO_INCREMENT,
    username VARCHAR(255) NOT NULL,
    role VARCHAR(50) NOT NULL,
    otp_hash VARCHAR(64) NOT NULL,
    expires_at DATETIME(6) NOT NULL,
    created_at DATETIME(6) NOT NULL,
    verified BIT(1) NOT NULL DEFAULT b'0',
    attempts INT NOT NULL DEFAULT 0,
    PRIMARY KEY (id),
    KEY idx_password_reset_user_role (username, role),
    KEY idx_password_reset_created (created_at)
);
