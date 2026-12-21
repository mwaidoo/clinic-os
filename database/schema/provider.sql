USE clinic_os_dev;

CREATE TABLE
    provider (
        id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
        npi CHAR(10) NOT NULL,
        first_name VARCHAR(32) NOT NULL,
        middle_name VARCHAR(32) NULL,
        last_name VARCHAR(32) NOT NULL,
        title VARCHAR(8) NULL,
        suffix VARCHAR(8) NULL,
        qualification VARCHAR(8) NOT NULL,
    ) ENGINE = InnoDB DEFAULT CHARACTER
SET
    UTF8MB4 COLLATE UTF8MB4_0900_AS_CS;

CREATE TABLE
    service_location (
        id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
        name VARCHAR(128) NOT NULL,
        npi CHAR(10) NOT NULL,
        facility_type ENUM ('OFFICE','HOSPITAL'),
        address_line_1 VARCHAR(128) NOT NULL,
        address_line_2 VARCHAR(128) NULL,
        city VARCHAR(64) NOT NULL,
        state CHAR(2) NOT NULL,
        postal_code CHAR(5) NOT NULL,
        phone_number CHAR(10) NULL,
        fax_number CHAR(10) NULL,
        UNIQUE (npi),
        INDEX idx_sl_name (name)
    ) ENGINE = InnoDB DEFAULT CHARACTER
SET
    UTF8MB4 COLLATE UTF8MB4_0900_AS_CS;