USE clinic_os_dev;

CREATE TABLE patient (
    id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(32) NOT NULL,
    last_name VARCHAR(32) NOT NULL,
    middle_name VARCHAR(32) NULL,
    title VARCHAR(8) NULL,
    suffix VARCHAR(8) NULL,
    first_alias VARCHAR(32) NULL,
    last_alias VARCHAR(32) NULL,
    birth_date DATE NOT NULL,
    mobile_phone_number CHAR(10) NULL,
    home_phone_number CHAR(10) NULL,
    work_phone_number CHAR(10) NULL,
    address_line_1 VARCHAR(64) NULL,
    address_line_2 VARCHAR(64) NULL,
    city VARCHAR(64) NULL,
    state CHAR(2) NULL,
    postal_code CHAR(5) NULL,
    created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
);

/*CREATE TABLE emergency_contact();*/

CREATE TABLE policy (
    id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    patient_id INT UNSIGNED NOT NULL,
    insurer_id INT UNSIGNED NOT NULL,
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