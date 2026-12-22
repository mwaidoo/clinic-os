USE clinic_os_dev;

CREATE TABLE
    insurer (
        id INT AUTO_INCREMENT PRIMARY KEY,
        code VARCHAR(16) NOT NULL,
        name VARCHAR(128) NOT NULL,
        payer_number VARCHAR(32) NULL UNIQUE,
        phone_number CHAR(10) NULL,
        fax_number CHAR(10) NULL,
        claims_address_line_1 VARCHAR(64) NULL,
        claims_address_line_2 VARCHAR(64) NULL,
        claims_city VARCHAR(64) NULL,
        claims_state CHAR(2) NULL,
        claims_postal_code CHAR(5) NULL,
    );

CREATE TABLE
    eligibility_status (
        id TINYINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
        code VARCHAR(16) NOT NULL,
        name VARCHAR(32) NOT NULL,
        description VARCHAR(64) NULL

    ); 

CREATE TABLE
    precedence (
        id TINYINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
        code CHAR(3) NOT NULL,
        name VARCHAR(32) NOT NULL,
        description VARCHAR(64) NULL
    );

CREATE TABLE
    policy (
        id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
        patient_id INT UNSIGNED NOT NULL REFERENCES patient (id),
        insurer_id INT UNSIGNED NOT NULL REFERENCES insurer (id),
        policy_number VARCHAR(64) NOT NULL,
        group_number VARCHAR(64) NULL,
        precedence_id TINYINT UNSIGNED NULL REFERENCES precedence (id),
        eligibility_status_id TINYINT UNSIGNED REFERENCES eligibility_status (id),
        effective_date DATE NULL,
        termination_date DATE NULL,
        UNIQUE (patient_id, precedence_id),
    );