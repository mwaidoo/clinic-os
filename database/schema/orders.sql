USE clinic_os_dev;

CREATE TABLE
    order_type (
        id TINYINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
        code VARCHAR(16) NOT NULL UNIQUE,
        name VARCHAR(32) NOT NULL UNIQUE,
        description VARCHAR(255) NULL
    ) ENGINE = INNODB DEFAULT CHARACTER
SET
    UTF8MB4 COLLATE UTF8MB4_0900_AS_CS;

CREATE TABLE
    urgency (
        id TINYINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
        code VARCHAR(16) NOT NULL UNIQUE,
        name VARCHAR(32) NOT NULL UNIQUE,
        description VARCHAR(255) NULL
    ) ENGINE = INNODB DEFAULT CHARACTER
SET
    UTF8MB4 COLLATE UTF8MB4_0900_AS_CS;

CREATE TABLE
    authorization_status (
        id TINYINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
        code VARCHAR(24) NOT NULL UNIQUE,
        name VARCHAR(32) NOT NULL UNIQUE,
        description VARCHAR(255) NULL,
    ) ENGINE = INNODB DEFAULT CHARACTER
SET
    UTF8MB4 COLLATE UTF8MB4_0900_AS_Csa

CREATE TABLE
    completion_status (
        id TINYINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
        code VARCHAR(16) NOT NULL UNIQUE,
        name VARCHAR(32) NOT NULL UNIQUE,
        description VARCHAR(255) NULL,
    ) ENGINE = INNODB DEFAULT CHARACTER
SET
    UTF8MB4 COLLATE UTF8MB4_0900_AS_CS;

CREATE TABLE
    medical_order (
        id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
        patient_id INT UNSIGNED NOT NULL,
        order_type_id TINYINT UNSIGNED NOT NULL,
        completion_status_id TINYINT UNSIGNED NOT NULL,
        authorization_status_id TINYINT UNSIGNED NOT NULL,
        urgency_id TINYINT UNSIGNED NOT NULL DEFAULT 1,
        ordering_npi CHAR(10) NOT NULL,
        rendering_npi CHAR(10) NULL,
        service_location_id INT UNSIGNED NULL,
        created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
        updated_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
        encounter_date DATE NULL,
        signed_at DATETIME NULL,
        target_date DATE NULL,
        expiration_date DATE NULL,
        FOREIGN KEY (patient_id) REFERENCES patient (id),
        FOREIGN KEY (order_type_id) REFERENCES order_type (id),
        FOREIGN KEY (completion_status_id) REFERENCES completion_status (id),
        FOREIGN KEY (authorization_status_id) REFERENCES authorization_status (id),
        FOREIGN KEY (urgency_id) REFERENCES urgency (id),
        FOREIGN KEY (ordering_npi) REFERENCES provider (npi),
        FOREIGN KEY (rendering_npi) REFERENCES provider (npi),
        FOREIGN KEY (service_location_id) REFERENCES service_location (id)
    ) ENGINE = INNODB DEFAULT CHARACTER
SET
    UTF8MB4 COLLATE UTF8MB4_0900_AS_CS;

CREATE TABLE
    medical_order_authorization_status_history (
        id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
        medical_order_id INT UNSIGNED NOT NULL,
        authorization_status_id TINYINT UNSIGNED NOT NULL,
        created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
        FOREIGN KEY (medical_order_id) REFERENCES medical_order (id),
        FOREIGN KEY (authorization_status_id) REFERENCES authorization_status (id)
    );

ENGINE = INNODB DEFAULT CHARACTER
SET
    UTF8MB4 COLLATE UTF8MB4_0900_AS_CS;

CREATE TABLE
    medical_order_completion_status_history (
        id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
        medical_order_id INT UNSIGNED NOT NULL,
        completion_status_id TINYINT UNSIGNED NOT NULL,
        created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
        FOREIGN KEY (order_id) REFERENCES medical_order (id),
        FOREIGN KEY (completion_status_id) REFERENCES completion_status (id)
    ) ENGINE = INNODB DEFAULT CHARACTER
SET
    UTF8MB4 COLLATE UTF8MB4_0900_AS_CS;

-- atomic level of medical order
CREATE TABLE
    service (
        id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
        medical_order_id INT UNSIGNED NOT NULL,
        cpt_code CHAR(5) NOT NULL,
        mod_1 CHAR(2) NULL,
        mod_2 CHAR(2) NULL,
        mod_3 CHAR(2) NULL,
        mod_4 CHAR(2) NULL,
        dx_1 VARCHAR(8) NOT NULL,
        dx_2 VARCHAR(8) NULL,
        dx_3 VARCHAR(8) NULL,
        dx_4 VARCHAR(8) NULL,
        units_ordered TINYINT UNSIGNED NOT NULL DEFAULT 1,
        created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
        updated_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
        FOREIGN KEY (medical_order_id) REFERENCES medical_order (id),
        FOREIGN KEY (cpt_code) REFERENCES code_db.cpt (code),
        FOREIGN KEY (mod_1) REFERENCES code_db.modifier (code),
        FOREIGN KEY (mod_2) REFERENCES code_db.modifier (code),
        FOREIGN KEY (mod_3) REFERENCES code_db.modifier (code),
        FOREIGN KEY (mod_4) REFERENCES code_db.modifier (code),
        FOREIGN KEY (dx_1) REFERENCES code_db.diagnosis (code),
        FOREIGN KEY (dx_2) REFERENCES code_db.diagnosis (code),
        FOREIGN KEY (dx_3) REFERENCES code_db.diagnosis (code),
        FOREIGN KEY (dx_4) REFERENCES code_db.diagnosis (code),
        CHECK (units_ordered > 0)
    ) ENGINE = INNODB DEFAULT CHARACTER
SET
    UTF8MB4 COLLATE UTF8MB4_0900_AS_CS;

CREATE TABLE
    assignment (
        id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
        medical_order_id INT UNSIGNED NOT NULL,
        policy_id INT UNSIGNED NOT NULL,
        policy_rank SMALLINT UNSIGNED NOT NULL,
        UNIQUE (medical_order_id, policy_id),
        UNIQUE (policy_id, policy_rank),
        FOREIGN KEY (policy_id) REFERENCES patient_db.policy (id),
        FOREIGN KEY (medical_order_id) REFERENCES medical_order (id)
    ) ENGINE = INNODB DEFAULT CHARACTER
SET
    UTF8MB4 COLLATE UTF8MB4_0900_AS_CS;

;

-- atomic authorization unit
CREATE TABLE
    task (
        id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
        service_id INT UNSIGNED NOT NULL,
        assignment_id INT UNSIGNED NOT NULL,
        UNIQUE (service_id, assignment_id),
        FOREIGN KEY (service_id) REFERENCES service (id),
        FOREIGN KEY (assignment_id) REFERENCES assignment (id)
    ) ENGINE = INNODB DEFAULT CHARACTER
SET
    UTF8MB4 COLLATE UTF8MB4_0900_AS_CS;

;

CREATE TABLE
    task_authorization_status_history (
        id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
        task_id INT UNSIGNED NOT NULL,
        authorization_status_id TINYINT UNSIGNED NOT NULL,
        created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
        FOREIGN KEY (task_id) REFERENCES task (id),
        FOREIGN KEY (authorization_status_id) REFERENCES authorization_status (id)
    ) ENGINE = INNODB DEFAULT CHARACTER
SET
    UTF8MB4 COLLATE UTF8MB4_0900_AS_CS;

;