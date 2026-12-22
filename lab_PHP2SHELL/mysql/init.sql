CREATE DATABASE IF NOT EXISTS northstar_reporting;

CREATE USER IF NOT EXISTS 'report_reader'@'127.0.0.1'
    IDENTIFIED BY 'reporting_ro_2026';
CREATE USER IF NOT EXISTS 'report_reader'@'localhost'
    IDENTIFIED BY 'reporting_ro_2026';

GRANT SELECT ON northstar_reporting.* TO 'report_reader'@'127.0.0.1';
GRANT SELECT ON northstar_reporting.* TO 'report_reader'@'localhost';

USE northstar_reporting;

CREATE TABLE IF NOT EXISTS service_accounts (
    id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(64) NOT NULL UNIQUE,
    password_hash CHAR(64) NOT NULL,
    service VARCHAR(64) NOT NULL,
    role VARCHAR(32) NOT NULL
);

INSERT INTO service_accounts
    (username, password_hash, service, role)
VALUES
    (
        'report',
        '04e77bf8f95cb3e1a36a59d1e93857c411930db646b46c218a0352e432023cf2',
        'ssh',
        'reporting'
    )
ON DUPLICATE KEY UPDATE
    password_hash=VALUES(password_hash),
    service=VALUES(service),
    role=VALUES(role);
