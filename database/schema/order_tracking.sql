USE order_db;

CREATE TABLE completion_status (
    id INT AUTO_INCREMENT PRIMARY KEY,
    code VARCHAR(16) NOT NULL UNIQUE,
    name VARCHAR(32) NOT NULL,
    description VARCHAR(255) NULL,
) ENGINE=InnoDB;

CREATE TABLE completion_status_history (
    order_id INT,
    completion_status_id INT NOT NULL,
    entry_date DATETIME NOT NULL,

    FOREIGN KEY (order_id) REFERENCES medical_order (id),
    FOREIGN KEY (completion_status_id) REFERENCES completion_status (id)
);

/*CREATE TABLE export();*/

/*CREATE TABLE import();*/

/*CREATE TABLE result();*/