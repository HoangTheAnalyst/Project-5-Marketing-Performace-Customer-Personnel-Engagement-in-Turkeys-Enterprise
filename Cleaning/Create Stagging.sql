
--Create Staging Tables and Load Data from Raw Tables
CREATE TABLE IF NOT EXISTS staging_employees LIKE raw_employees;

CREATE TABLE IF NOT EXISTS staging_companies LIKE raw_companies;

INSERT INTO staging_employees SELECT * FROM raw_employees;
INSERT INTO staging_companies SELECT * FROM raw_companies;

