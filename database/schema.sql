CREATE DATABASE IF NOT EXISTS biocodelab CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE biocodelab;

CREATE TABLE users(
id INT AUTO_INCREMENT PRIMARY KEY,
name VARCHAR(100) NOT NULL,
email VARCHAR(100) UNIQUE NOT NULL,
password VARCHAR(255) NOT NULL,
role ENUM('admin','guru','siswa') NOT NULL,
created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

CREATE TABLE classes(
id INT AUTO_INCREMENT PRIMARY KEY,
name VARCHAR(100) NOT NULL,
created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

CREATE TABLE projects(
id INT AUTO_INCREMENT PRIMARY KEY,
class_id INT NULL,
title VARCHAR(200) NOT NULL,
description TEXT,
created_by INT,
created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
FOREIGN KEY(class_id) REFERENCES classes(id),
FOREIGN KEY(created_by) REFERENCES users(id)
);

CREATE TABLE project_members(
id INT AUTO_INCREMENT PRIMARY KEY,
project_id INT,
user_id INT,
FOREIGN KEY(project_id) REFERENCES projects(id),
FOREIGN KEY(user_id) REFERENCES users(id)
);

CREATE TABLE observations(
id INT AUTO_INCREMENT PRIMARY KEY,
project_id INT,
user_id INT,
observation_date DATE,
temperature DECIMAL(5,2) NULL,
ph DECIMAL(4,2) NULL,
notes TEXT,
FOREIGN KEY(project_id) REFERENCES projects(id),
FOREIGN KEY(user_id) REFERENCES users(id)
);

CREATE TABLE reflections(
id INT AUTO_INCREMENT PRIMARY KEY,
project_id INT,
user_id INT,
reflection TEXT,
FOREIGN KEY(project_id) REFERENCES projects(id),
FOREIGN KEY(user_id) REFERENCES users(id)
);

CREATE TABLE reports(
id INT AUTO_INCREMENT PRIMARY KEY,
project_id INT,
generated_by INT,
file_path VARCHAR(255),
created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
FOREIGN KEY(project_id) REFERENCES projects(id),
FOREIGN KEY(generated_by) REFERENCES users(id)
);

INSERT INTO users(name,email,password,role)
VALUES('Administrator','admin@biocodelab.local',
'$2y$10$A0Y4t3p0l7LJgR5QkgYQ8O7nwjxQv9mZlJqjL0s0M6r2S2j1c3mQm','admin');
-- Password: admin123
