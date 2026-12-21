USE clinic_os_dev;

CREATE TABLE service_location (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(128) NOT NULL,
    npi CHAR(10) NULL
) ENGINE=InnoDB;