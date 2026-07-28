-- ============================================================
-- Migration: V1__create_users_table.sql
-- Description: Initial schema creation for core users table
-- Target DB: MySQL 8.0+
-- Engine: InnoDB | Encoding: utf8mb4
-- ============================================================

CREATE TABLE users (
                       id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,

    -- Authentication & Identity
                       email VARCHAR(255) NOT NULL,
                       phone_number VARCHAR(20) NULL,
                       password VARCHAR(255) NULL, -- Stores hashed password (NULL for external OAuth)

    -- Core Profile
                       first_name VARCHAR(100) NULL,
                       last_name VARCHAR(100) NULL,
                       enrolled_in VARCHAR(100) NULL, -- Course / batch identifier (e.g. b31)

    -- Status & Permissions
                       status ENUM('pending', 'active', 'suspended', 'deleted') NOT NULL DEFAULT 'pending',
                       email_verified_at TIMESTAMP NULL DEFAULT NULL,

    -- Audit Timestamps
                       created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
                       updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
                       deleted_at TIMESTAMP NULL DEFAULT NULL,

    -- Constraints & Indexes
                       CONSTRAINT uq_users_email UNIQUE (email),
                       CONSTRAINT uq_users_phone UNIQUE (phone_number),
                       INDEX idx_users_enrolled_in (enrolled_in),
                       INDEX idx_users_status (status),
                       INDEX idx_users_created_at (created_at)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;