DROP DATABASE IF EXISTS order_db;
CREATE DATABASE order_db;
USE order_db;

CREATE TABLE order_type (
    id INT AUTO_INCREMENT PRIMARY KEY,
    code VARCHAR(16) NOT NULL UNIQUE,
    name VARCHAR(32) NOT NULL UNIQUE,
    description VARCHAR(255) NULL
) ENGINE=InnoDB;

CREATE TABLE urgency (
    id INT AUTO_INCREMENT PRIMARY KEY,
    code VARCHAR(16) NOT NULL UNIQUE,
    name VARCHAR(32) NOT NULL UNIQUE,
    description VARCHAR(255) NULL
) ENGINE=InnoDB;

CREATE TABLE medical_order (
    id INT AUTO_INCREMENT PRIMARY KEY,
    patient_id INT NOT NULL,
    urgency_id INT NOT NULL,
    type_id INT NOT NULL,
    ordering_npi CHAR(10) NOT NULL,
    rendering_npi CHAR(10) NULL,
    service_location_id INT NULL,
    draft_date DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    signature_date DATETIME NULL,
    target_date DATE NULL,
    expiration_date DATE NOT NULL,

    FOREIGN KEY (patient_id) REFERENCES patient_db.patient (id),
    FOREIGN KEY (urgency_id) REFERENCES urgency (id),
    FOREIGN KEY (type_id) REFERENCES order_type (id),
    FOREIGN KEY (ordering_npi) REFERENCES provider_db.provider (npi),
    FOREIGN KEY (rendering_npi) REFERENCES provider_db.provider (npi),
    FOREIGN KEY (service_location_id) REFERENCES provider_db.service_location (id)
) ENGINE=InnoDB;

/*atomic level of medical order*/
CREATE TABLE service (
    id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT NOT NULL,
    cpt_id INT NOT NULL,
    mod_1 CHAR(2) NULL,
    mod_2 CHAR(2) NULL,
    mod_3 CHAR(2) NULL,
    mod_4 CHAR(2) NULL,
    dx_1 VARCHAR(7) NOT NULL,
    dx_2 VARCHAR(7) NULL,
    dx_3 VARCHAR(7) NULL,
    dx_4 VARCHAR(7) NULL,
    units_ordered SMALLINT UNSIGNED NOT NULL DEFAULT 1,

    FOREIGN KEY (order_id) REFERENCES medical_order (id),
    FOREIGN KEY (cpt_id) REFERENCES code_db.cpt (id),
    FOREIGN KEY (mod_1) REFERENCES code_db.modifier (code),
    FOREIGN KEY (mod_2) REFERENCES code_db.modifier (code),
    FOREIGN KEY (mod_3) REFERENCES code_db.modifier (code),
    FOREIGN KEY (mod_4) REFERENCES code_db.modifier (code),
    FOREIGN KEY (dx_1) REFERENCES code_db.diagnosis (code),
    FOREIGN KEY (dx_2) REFERENCES code_db.diagnosis (code),
    FOREIGN KEY (dx_3) REFERENCES code_db.diagnosis (code),
    FOREIGN KEY (dx_4) REFERENCES code_db.diagnosis (code),
    CHECK (units_ordered > 0)
) ENGINE=InnoDB;