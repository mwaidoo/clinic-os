DROP DATABASE IF EXISTS medical_code_db;
CREATE DATABASE medical_code_db;
USE medical_code_db;

CREATE TABLE cpt (
    id INT AUTO_INCREMENT PRIMARY KEY,
    code CHAR(5) NOT NULL UNIQUE,
    description VARCHAR(255) NULL,
) ENGINE=InnoDB;

CREATE TABLE modifier (
    id INT AUTO_INCREMENT PRIMARY KEY,
    code CHAR(2) NOT NULL UNIQUE,
    description VARCHAR(255) NULL
) ENGINE=InnoDB;

-- TODO: modifier validation: needs rework, skipped for now
/*
CREATE TABLE cpt_category();
CREATE TABLE modifier_category (
    modifier_id INT NOT NULL,
    category_id INT NOT NULL,

    PRIMARY KEY (modifier_id, category_id),
    INDEX idx_mc_category (category_id),

    CONSTRAINT fk_mc_modifier FOREIGN KEY (modifier_id) REFERENCES modifier (id) ON DELETE CASCADE,
    CONSTRAINT fk_mc_category FOREIGN KEY (category_id) REFERENCES category (id) ON DELETE CASCADE
) ENGINE=InnoDB;

-- cpt-modifier pairs must agree on category

CREATE TABLE cpt_modifier_override (-- stores exceptions to cpt-modifier pairing rules
    cpt_id INT NOT NULL,
    modifier_id INT NOT NULL,
    is_allowed TINYINT(1) NOT NULL,

    PRIMARY KEY (cpt_id, modifier_id),
    INDEX idx_cmo_modifier (modifier_id),

    CONSTRAINT fk_cmo_cpt FOREIGN KEY (cpt_id) REFERENCES cpt (id) ON DELETE CASCADE,
    CONSTRAINT fk_cmo_modifier FOREIGN KEY (modifier_id) REFERENCES modifier (id) ON DELETE CASCADE
) ENGINE=InnoDB;

-- validates CPT-modifier pairings
/*
SELECT COALESCE(
    -- check for an explicit exception
    (SELECT is_allowed FROM cpt_modifier_override WHERE cpt_id = ? AND modifier_id = ?),
    
    -- if no exception exists, fall back to the general category rule
    EXISTS(
        SELECT 1
        FROM modifier_category mc
        JOIN cpt c ON c.category_id = mc.category_id
        WHERE c.id = ? AND mc.modifier_id = ?
    )
) AS is_valid;
*/

CREATE TABLE icd10 (
    id INT AUTO_INCREMENT PRIMARY KEY,
    code VARCHAR(8) NOT NULL UNIQUE,
    description VARCHAR(255) NOT NULL
) ENGINE=InnoDB;
*/