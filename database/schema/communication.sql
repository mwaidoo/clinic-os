DROP DATABASE IF EXISTS communication_db;
CREATE DATABASE communication_db;
USE communication_db;

CREATE TABLE communication (
    id INT AUTO_INCREMENT PRIMARY KEY,
    communication_method ENUM ('TEL','FAX','WEB') NOT NULL,
    communication_date DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
    ref_no VARCHAR(32) NULL
);

CREATE TABLE tel_comm (
    communication_id INT PRIMARY KEY,
    from_number CHAR(11) NOT NULL,
    from_company_name VARCHAR(64) NOT NULL,
    from_department_name VARCHAR(64) NOT NULL,
    staff_first_name VARCHAR(32) NOT NULL,
    staff_last_initial CHAR(1) NOT NULL,

    to_number CHAR(11) NOT NULL,
    to_company_name VARCHAR(64) NOT NULL,
    to_department_name VARCHAR(64) NOT NULL,
    agent_first_name VARCHAR(32) NOT NULL,
    agent_last_initial CHAR(1) NOT NULL,

    FOREIGN KEY (communication_id) REFERENCES communication (id)
);

CREATE TABLE fax_comm (
    communication_id INT PRIMARY KEY,
    from_number CHAR(11) NOT NULL,
    from_company_name VARCHAR(64) NOT NULL,
    from_department_name VARCHAR(64) NOT NULL,
    staff_first_name VARCHAR(32) NOT NULL,
    staff_last_initial CHAR(1) NOT NULL,
    
    to_number CHAR(11) NOT NULL,
    to_company_name VARCHAR(64) NOT NULL,
    to_department_name VARCHAR(64) NOT NULL,
    agent_first_name VARCHAR(32) NOT NULL,
    agent_last_initial CHAR(1) NOT NULL,

    FOREIGN KEY (communication_id) REFERENCES communication (id)
);

CREATE TABLE web_comm (
    communication_id INT PRIMARY KEY,
    url VARCHAR(2048) NOT NULL,
    website_name VARCHAR(64) NOT NULL,

    FOREIGN KEY (communication_id) REFERENCES communication (id)
)