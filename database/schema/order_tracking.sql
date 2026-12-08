USE order_db;

CREATE TABLE completion_status (
    id INT AUTO_INCREMENT PRIMARY KEY,
    code VARCHAR(16) NOT NULL UNIQUE,
    name VARCHAR(32) NOT NULL,
    description VARCHAR(255) NULL,
    is_terminal TINYINT(1) NOT NULL DEFAULT 0
) ENGINE=InnoDB;

CREATE TABLE completion_status_history (
    order_id INT,
    status_id INT NOT NULL,
    updated_at DATETIME NOT NULL,

    FOREIGN KEY (order_id) REFERENCES medical_order (id),
    FOREIGN KEY (status_id) REFERENCES order_status
);

/*CREATE TABLE export();*/

/*CREATE TABLE import();*/

/*CREATE TABLE result();*/