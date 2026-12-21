USE clinic_os_dev;

CREATE TABLE
    pa_requirement_inquiry (
        task_id INT,
        communication_id INT,
        PRIMARY KEY (task_id, communication_id),
        FOREIGN KEY (task_id) REFERENCES task (id) FOREIGN KEY (communication_id) REFERENCES communication_db.communication (type_id)
    );

CREATE TABLE
    pa_requirement_determination (
        task_id INT,
        communication_id INT,
        determination ENUM ('PA REQUIRED', 'PA NOT REQUIRED') NOT NULL,
        determination_date DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
        PRIMARY KEY (task_id, communication_id),
        FOREIGN KEY (task_id, communication_id) REFERENCES pa_requirement_inquiry (task_id, communication_id)
    ) ENGINE = InnoDB;

CREATE TABLE
    pa_request (
        task_id INT,
        communication_id INT,
        PRIMARY KEY (task_id, communication_id),
        FOREIGN KEY (task_id) REFERENCES task (id),
        FOREIGN KEY (communication_id) REFERENCES communication_db.communication (type_id)
    ) ENGINE = InnoDB;

CREATE TABLE
    denial (
        task_id INT,
        communication_id INT,
        denial_no VARCHAR(32) NULL,
        reason VARCHAR(255) NULL,
        PRIMARY KEY (task_id, communication_id),
        FOREIGN KEY (task_id, communication_id) REFERENCES pa_request (task_id, communication_id)
    ) ENGINE = InnoDB;

CREATE TABLE
    appeal (
        task_id INT,
        communication_id INT appeal_no VARCHAR(32) NULL,
        reason VARCHAR(255) NULL,
        PRIMARY KEY (task_id, communication_id),
        FOREIGN KEY (task_id, communication_id) REFERENCES denial (task_id, communication_id)
    ) ENGINE = InnoDB;

CREATE TABLE
    approval (
        task_id INT,
        communication_id INT,
        approval_no VARCHAR(32) NOT NULL,
        units_approved SMALLINT UNSIGNED NOT NULL,
        decision_date DATETIME NULL,
        effective_date DATE NOT NULL,
        expiration_date DATE NOT NULL,
        PRIMARY KEY (task_id, communication_id),
        FOREIGN KEY (task_id, communication_id) REFERENCES pa_request (task_id, communication_id)
    ) ENGINE = InnoDB;

CREATE TABLE
    utilization (
        task_id INT,
        communication_id INT,
        units_consumed SMALLINT UNSIGNED NOT NULL,
        PRIMARY KEY (task_id, communication_id),
        FOREIGN KEY (task_id, communication_id) REFERENCES approval (task_id, communication_id)
    ) ENGINE = InnoDB;