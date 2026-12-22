/*
ENGINE = InnoDB DEFAULT CHARSET UTF8MB4 COLLATE UTF8MB4_0900_AS_CS;
*/
DROP DATABASE IF EXISTS clinic_os_dev;
CREATE DATABASE clinic_os_dev;
USE clinic_os_dev;

CREATE TABLE
    sex (
        id TINYINT UNSIGNED PRIMARY KEY,
        code CHAR(1) NOT NULL UNIQUE,
        name VARCHAR(8) NOT NULL UNIQUE,
        description VARCHAR(64) NULL
    );

INSERT INTO sex (id, code, name, description)
VALUES 
    (0, 'U', 'unknown', NULL),
    (1, 'M', 'male', NULL),
    (2, 'F', 'female', NULL);

CREATE TABLE
    race (
        id TINYINT UNSIGNED PRIMARY KEY,
        code VARCHAR(16) NOT NULL UNIQUE,
        name VARCHAR(64) NOT NULL UNIQUE,
        description VARCHAR(128) NULL
    );

INSERT INTO race (id, code, name, description) 
VALUES
    (1, 'AIAN', 'American Indian or Alaska Native', NULL),
    (2, 'ASIAN', 'Asian', NULL),
    (3, 'BLACK', 'Black or African American', NULL),
    (4, 'MENA', 'Middle Eastern or North African', NULL),
    (5, 'NHPI', 'Native Hawaiian or Other Pacific Islander', NULL),
    (6, 'WHITE', 'White', NULL),
    (7, 'MULTI', 'Two or More Races', NULL),
    (8, 'OTHER', 'Other', NULL),
    (9, 'DECLINE', 'Prefer Not to Say', NULL);

CREATE TABLE
    ethnicity (
        id TINYINT UNSIGNED PRIMARY KEY,
        code VARCHAR(16) NOT NULL UNIQUE,
        name VARCHAR(64) NOT NULL UNIQUE,
        description VARCHAR(128) NULL
    );

INSERT INTO ethnicity (id, code, name, description)
VALUES
    (1, 'HISP', 'Hispanic or Latino', NULL),
    (2, 'NON_HISP', 'Not Hispanic or Latino', NULL),
    (3, 'DECLINE', 'Prefer Not to Say', NULL);

CREATE TABLE
    patient (
        id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
        title VARCHAR(8) NULL,
        first_name VARCHAR(32) NOT NULL,
        middle_name VARCHAR(32) NULL,
        last_name VARCHAR(32) NOT NULL,
        suffix VARCHAR(8) NULL,
        first_alias VARCHAR(32) NULL,
        last_alias VARCHAR(32) NULL,
        birth_date DATE NOT NULL,
        sex_id TINYINT UNSIGNED NULL REFERENCES sex (id),
        race_id TINYINT UNSIGNED NULL REFERENCES race (id),
        ethnicity_id TINYINT UNSIGNED NULL REFERENCES ethnicity (id),
        cell_phone_number CHAR(10) NULL,
        home_phone_number CHAR(10) NULL,
        work_phone_number CHAR(10) NULL,
        email_address VARCHAR(128) NULL,
        address_line_1 VARCHAR(64) NULL,
        address_line_2 VARCHAR(64) NULL,
        city VARCHAR(64) NULL,
        state CHAR(2) NULL,
        postal_code CHAR(5) NULL
    );

INSERT INTO patient (title, first_name, middle_name, last_name, suffix, first_alias, last_alias, birth_date, sex_id, race_id, ethnicity_id, cell_phone_number, home_phone_number, work_phone_number, email_address, address_line_1, address_line_2, city, state, postal_code)
VALUES 
    (NULL, 'Jake', NULL, 'Dawson', NULL, NULL, NULL, '1980-03-05', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
    (NULL, 'Riley', NULL, 'Jackson', NULL, NULL, NULL, '1981-02-03', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
    (NULL, 'Carl', NULL, 'Liu', NULL, NULL, NULL, '1996-07-09', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);

CREATE TABLE
    relationship (
        id TINYINT UNSIGNED PRIMARY KEY,
        code VARCHAR(16) NOT NULL UNIQUE,
        name VARCHAR(64) NOT NULL UNIQUE,
        description VARCHAR(64) NULL
    );

INSERT INTO relationship (id, code, name, description)
VALUES
    (1, 'FAMILY', 'family', NULL),
    (2, 'NEIGHBOR', 'neighbor', NULL),
    (3, 'FRIEND', 'friend', NULL),
    (4, 'COWORKER', 'coworker', NULL);

CREATE TABLE
    emergency_contact (
        id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
        patient_id INT UNSIGNED REFERENCES patient (id),
        first_name VARCHAR(32) NOT NULL,
        middle_name VARCHAR(32) NULL,
        last_name VARCHAR(32) NULL,
        title VARCHAR(8) NULL,
        suffix VARCHAR(8) NULL,
        relationship_id TINYINT UNSIGNED NOT NULL REFERENCES relationship (id),
        cell_phone_number CHAR(10) NULL,
        home_phone_number CHAR(10) NULL,
        work_phone_number CHAR(10) NULL,
        address_line_1 VARCHAR(64) NULL,
        address_line_2 VARCHAR(64) NULL,
        city VARCHAR(64) NULL,
        state CHAR(2) NULL,
        postal_code CHAR(5) NULL
    );

  INSERT INTO emergency_contact (patient_id, first_name, middle_name, last_name, title, suffix, relationship_id, cell_phone_number, home_phone_number, work_phone_number, address_line_1, address_line_2, city, state, postal_code)
  VALUES
    (1, 'Zach', NULL, 'Price', NULL, NULL, 3, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL)