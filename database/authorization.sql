CREATE TABLE pa_requirement_inquiry (
    task_id INT,
    communication_id INT AUTO_INCREMENT,
    submission_method ENUM ('TEL','FAX','WEB'),
    submitted_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,

    PRIMARY KEY (task_id, communication_id),
    FOREIGN KEY (task_id) REFERENCES task (id)
);

CREATE TABLE pa_requirement_determination (
    task_id INT PRIMARY KEY,
    determination ENUM ('PA REQUIRED', 'PA NOT REQUIRED') NOT NULL,
    determined_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,

    FOREIGN KEY (task_id) REFERENCES task (id)
) ENGINE=InnoDB;

CREATE TABLE pa_request (
    task_id INT,
    communication_id INT AUTO_INCREMENT,
    submission_method ENUM ('TEL','FAX','WEB'),
    submitted_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    request_id VARCHAR(32) NULL,

    PRIMARY KEY (task_id, communication_id),
    FOREIGN KEY (task_id) REFERENCES task (id),
    CHECK (units_requested > 0)
) ENGINE=InnoDB;

CREATE TABLE denial (
    task_id INT,
    communication_id INT,
    decision_id VARCHAR(32) NULL,
    reason VARCHAR(255) NULL,

    PRIMARY KEY (task_id, communication_id),
    FOREIGN KEY (task_id, communication_id) REFERENCES pa_request(task_id, communication_id)
) ENGINE=InnoDB;

CREATE TABLE appeal (
    task_id INT NOT NULL,
    communication_id INT,
    request_id VARCHAR(32) NULL,
    reason VARCHAR(255) NULL,

    PRIMARY KEY (task_id, communication_id),
    FOREIGN KEY (task_id, communication_id) REFERENCES denial(task_id, communication_id)
 ) ENGINE=InnoDB;

CREATE TABLE approval (
    task_id INT NOT NULL,
    communication_id INT NOT NULL,
    approval_id VARCHAR(32) NOT NULL,
    units_approved SMALLINT UNSIGNED NOT NULL,
    decided_on DATETIME NULL,
    effective_on DATE NOT NULL,
    expires_on DATE NOT NULL,

    PRIMARY KEY (task_id, communication_id),
    FOREIGN KEY (task_id, communication_id) REFERENCES pa_request(task_id, communication_id)
) ENGINE=InnoDB;

CREATE TABLE utilization (
    task_id INT,
    communication_id INT,
    units_consumed SMALLINT UNSIGNED NOT NULL,
    service_date DATE,
    appt_id INT NULL,
    faxed_to CHAR(10) NULL,

    PRIMARY KEY (task_id, communication_id),
    FOREIGN KEY (task_id, communication_id) REFERENCES approval (task_id, communication_id)
) ENGINE=InnoDB;