DROP DATABASE IF EXISTS patient_db;
CREATE DATABASE patient_db;
USE patient_db;

CREATE TABLE patient (
    id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(8),
    suffix VARCHAR(8),
    name_first VARCHAR(32) NOT NULL,
    name_last VARCHAR(32) NOT NULL,
    name_middle VARCHAR(32) NULL,
    alias_first VARCHAR(32) NULL,
    alias_last VARCHAR(32) NULL,
    date_birth DATE NOT NULL,
    address_line_1 VARCHAR(64) NULL,
    address_line_2 VARCHAR(64) NULL,
    city VARCHAR(64) NULL,
    state CHAR(2) NULL,
    zip CHAR(5) NULL,
    date_created DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
);

/*CREATE TABLE emergency_contact();*/

CREATE TABLE policy (
    id INT AUTO_INCREMENT PRIMARY KEY,
    patient_id INT NOT NULL,
    insurer_id INT NOT NULL,
    member_id VARCHAR(64) NOT NULL,
    group_number VARCHAR(64) NULL,
    coverage_rank TINYINT UNSIGNED NULL, -- 1 = Primary, 2 = Secondary, NULL = Inactive/Unranked
    eligibility_status VARCHAR(24) NOT NULL DEFAULT 'UNKNOWN',
    effective_date DATE NULL,
    termination_date DATE NULL,

    UNIQUE (patient_id, coverage_rank),
    INDEX idx_pp_patient (patient_id),

    CONSTRAINT fk_pp_patient FOREIGN KEY (patient_id) REFERENCES patient (id),
    CONSTRAINT fk_pp_insurer FOREIGN KEY (insurer_id) REFERENCES insurer (id),
    CONSTRAINT chk_pp_rank CHECK (coverage_rank BETWEEN 1 AND 5),
    CONSTRAINT chk_pp_active_rank CHECK (
        (eligibility_status = 'INACTIVE' AND coverage_rank IS NULL)
        OR
        (eligibility_status <> 'INACTIVE')
    )
) ENGINE=InnoDB;