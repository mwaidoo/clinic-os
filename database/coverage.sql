CREATE TABLE coverage_inquiry (
    task_id INT,
    communication_id INT,
    request_id VARCHAR(32) NULL,

    PRIMARY KEY (task_id, communication_id),
    FOREIGN KEY (task_id) REFERENCES task (id),
    FOREIGN KEY (communication_id) REFERENCES communication_db.communication (id)
);

CREATE TABLE coverage_determination (
    task_id INT,
    communication_id INT,
    determination ENUM ('BENEFIT','EXCLUSION'),
    determined_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,

    PRIMARY KEY (task_id, communication_id),
    FOREIGN KEY (task_id, communication_id) REFERENCES coverage_inquiry (task_id, communication_id)
 );

CREATE TABLE benefit (
    task_id INT,
    communication_id INT,
    max_all_amt DECIMAL(10,2) NOT NULL,
    coins_rate DECIMAL(5,4) NOT NULL,
    copay DECIMAL(10,2) NOT NULL,
    ded_applies TINYINT(1) NOT NULL,

    PRIMARY KEY (task_id, communication_id),
    FOREIGN KEY (task_id, communication_id) REFERENCES coverage_determination (task_id, communication_id),

    CHECK (max_all_amt >= 0),
    CHECK (coins_rate BETWEEN 0 AND 1),
    CHECK (copay_amount >= 0)
) ENGINE=InnoDB;

CREATE TABLE exclusion (
    task_id INT,
    communication_id INT,
    reason VARCHAR(255) NULL

    PRIMARY KEY (task_id, communication_id),
    FOREIGN KEY (task_id, communication_id) REFERENCES coverage_determination (task_id, communication_id)
) ENGINE=InnoDB;