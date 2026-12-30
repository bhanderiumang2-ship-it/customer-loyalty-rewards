CREATE DATABASE IF NOT EXISTS factory_rewards CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE factory_rewards;

CREATE TABLE admins (
 id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
 name VARCHAR(100) NOT NULL,
 email VARCHAR(190) NOT NULL UNIQUE,
 password_hash VARCHAR(255) NOT NULL,
 created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

CREATE TABLE customers (
 id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
 name VARCHAR(100) NOT NULL,
 email VARCHAR(190) NOT NULL UNIQUE,
 phone VARCHAR(20) NULL,
 password_hash VARCHAR(255) NOT NULL,
 points_balance INT UNSIGNED NOT NULL DEFAULT 0,
 created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
 updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB;

CREATE TABLE products (
 id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
 name VARCHAR(150) NOT NULL,
 sku VARCHAR(60) NOT NULL UNIQUE,
 points_per_box INT UNSIGNED NOT NULL DEFAULT 10,
 active TINYINT(1) NOT NULL DEFAULT 1,
 created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

CREATE TABLE box_codes (
 id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
 product_id BIGINT UNSIGNED NOT NULL,
 code_hash CHAR(64) NOT NULL UNIQUE,
 status ENUM('active','redeemed','disabled') NOT NULL DEFAULT 'active',
 redeemed_by BIGINT UNSIGNED NULL,
 redeemed_at TIMESTAMP NULL,
 created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
 CONSTRAINT fk_codes_product FOREIGN KEY (product_id) REFERENCES products(id),
 CONSTRAINT fk_codes_customer FOREIGN KEY (redeemed_by) REFERENCES customers(id),
 INDEX idx_codes_status (status)
) ENGINE=InnoDB;

CREATE TABLE rewards (
 id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
 name VARCHAR(150) NOT NULL,
 description TEXT NULL,
 points_cost INT UNSIGNED NOT NULL,
 stock INT UNSIGNED NOT NULL DEFAULT 0,
 active TINYINT(1) NOT NULL DEFAULT 1,
 created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

CREATE TABLE redemptions (
 id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
 customer_id BIGINT UNSIGNED NOT NULL,
 reward_id BIGINT UNSIGNED NOT NULL,
 points_spent INT UNSIGNED NOT NULL,
 status ENUM('requested','approved','fulfilled','rejected') NOT NULL DEFAULT 'requested',
 created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
 updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
 CONSTRAINT fk_redemption_customer FOREIGN KEY (customer_id) REFERENCES customers(id),
 CONSTRAINT fk_redemption_reward FOREIGN KEY (reward_id) REFERENCES rewards(id),
 INDEX idx_redemption_status (status, created_at)
) ENGINE=InnoDB;

CREATE TABLE points_ledger (
 id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
 customer_id BIGINT UNSIGNED NOT NULL,
 points_change INT NOT NULL,
 reason VARCHAR(255) NOT NULL,
 reference_type ENUM('box_code','redemption','admin_adjustment') NOT NULL,
 reference_id BIGINT UNSIGNED NULL,
 created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
 CONSTRAINT fk_ledger_customer FOREIGN KEY (customer_id) REFERENCES customers(id),
 INDEX idx_ledger_customer (customer_id, created_at)
) ENGINE=InnoDB;

INSERT INTO products (name,sku,points_per_box) VALUES
('Premium Product Box','PRM-001',10),
('Family Pack Box','FAM-002',15);
INSERT INTO rewards (name,description,points_cost,stock) VALUES
('₹100 Shopping Voucher','Use this voucher on your next purchase.',100,50),
('Factory Gift Pack','A special gift pack from our factory.',150,25),
('Premium Merchandise','Branded factory merchandise.',250,10);
