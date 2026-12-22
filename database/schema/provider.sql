USE clinic_os_dev;

CREATE TABLE
    provider_type (
        id TINYINT UNSIGNED PRIMARY KEY,
        code CHAR(1) NOT NULL,
        name VARCHAR(32) NOT NULL,
        description VARCHAR(64) NULL
    );

CREATE TABLE
    provider (
        id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
        npi CHAR(10) NULL UNIQUE,
        provider_type_id TINYINT UNSIGNED NULL REFERENCES provider_type (id)
    );

CREATE TABLE
    individual_provider (
        provider_id INT UNSIGNED PRIMARY KEY REFERENCES provider (id),
        first_name VARCHAR(32) NOT NULL,
        middle_name VARCHAR(32) NULL,
        last_name VARCHAR(32) NOT NULL,
        title VARCHAR(8) NULL,
        suffix VARCHAR(8) NULL
    );

CREATE TABLE
    group_provider (
        provider_id INT UNSIGNED PRIMARY KEY REFERENCES provider (id),
        group_name VARCHAR(64)
    );

CREATE TABLE
    qualification (
        id TINYINT UNSIGNED PRIMARY KEY,
        code VARCHAR(8),
        name VARCHAR(32),
        description VARCHAR(64)
    );

CREATE TABLE
    provider_qualification (
        id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
        provider_id INT UNSIGNED REFERENCES provider (id),
        qualification_id TINYINT UNSIGNED REFERENCES qualification (id)
    );

CREATE TABLE
    place_of_service (
        id CHAR(2) PRIMARY KEY,
        name VARCHAR(32) NOT NULL UNIQUE,
        description VARCHAR(64) NULL
    );

CREATE TABLE
    service_location (
        id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
        name VARCHAR(128) NOT NULL,
        place_of_service_id CHAR(2) NULL,
        address_line_1 VARCHAR(128) NOT NULL,
        address_line_2 VARCHAR(128) NULL,
        city VARCHAR(64) NOT NULL,
        state CHAR(2) NOT NULL,
        postal_code CHAR(5) NOT NULL,
        phone_number CHAR(10) NULL,
        fax_number CHAR(10) NULL
    );

CREATE TABLE
    provider_service_location (
        id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
        provider_id INT UNSIGNED REFERENCES provider (id),
        service_location_id INT UNSIGNED REFERENCES service_location (id)
    );