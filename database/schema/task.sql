CREATE TABLE assignment (-- TODO: consider renaming to order_policy_assignment/pairing
    id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT NOT NULL,
    policy_id INT NOT NULL,
    payer_rank SMALLINT NOT NULL,

    UNIQUE (order_id, policy_id),
    UNIQUE (policy_id, payer_rank),
    FOREIGN KEY (policy_id) REFERENCES patient_db.policy (id),
    FOREIGN KEY (order_id) REFERENCES medical_order (id)
);

/*atomic authorization unit*/
CREATE TABLE task (-- TODO: consider renaming to authorization_task/unit/item or service_request 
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
    is_terminal TINYINT(1) NOT NULL DEFAULT 0
) ENGINE=InnoDB;

CREATE TABLE authorization_status_history (
    id INT AUTO_INCREMENT PRIMARY KEY,
    task_id INT,
    authorization_status_id INT NOT NULL,
    updated_at DATETIME NOT NULL,

    FOREIGN KEY (task_id) REFERENCES task (id),
    FOREIGN KEY (authorization_status_id) REFERENCES authorization_status (id)
);
