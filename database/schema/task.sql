USE order_db;

CREATE TABLE assignment (
    id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT NOT NULL,
    policy_id INT NOT NULL,
    policy_rank SMALLINT NOT NULL,

    UNIQUE (order_id, policy_id),
    UNIQUE (policy_id, policy_rank),
    FOREIGN KEY (policy_id) REFERENCES patient_db.policy (id),
    FOREIGN KEY (order_id) REFERENCES medical_order (id)
);

/*atomic authorization unit*/
CREATE TABLE task (
    id INT AUTO_INCREMENT PRIMARY KEY,
    service_id INT NOT NULL,
    assignment_id INT NOT NULL,

    UNIQUE (service_id, assignment_id),
    FOREIGN KEY (service_id) REFERENCES service (id),
    FOREIGN KEY (assignment_id) REFERENCES assignment (id)
);

CREATE TABLE authorization_status (
    id INT AUTO_INCREMENT PRIMARY KEY,
    code VARCHAR(24) NOT NULL UNIQUE,
    name VARCHAR(32) NOT NULL,
    description VARCHAR(255) NULL,
) ENGINE=InnoDB;

CREATE TABLE authorization_status_history (
    id INT AUTO_INCREMENT PRIMARY KEY,
    task_id INT,
    authorization_status_id INT NOT NULL,
    entry_date DATETIME NOT NULL,

    FOREIGN KEY (task_id) REFERENCES task (id),
    FOREIGN KEY (authorization_status_id) REFERENCES authorization_status (id)
);
