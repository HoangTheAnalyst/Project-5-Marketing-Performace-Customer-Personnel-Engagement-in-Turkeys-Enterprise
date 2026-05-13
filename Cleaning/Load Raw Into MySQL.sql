-- Active: 1777608730901@@127.0.0.1@3306@marketing
--Create & Use Database
DROP DATABASE IF EXISTS marketing;
CREATE DATABASE marketing;
USE marketing;

-- Create Raw Tables
CREATE TABLE raw_employees (
    employee_id VARCHAR(255),
    employee_name VARCHAR(255),
    department VARCHAR(255),
    company_id VARCHAR(255),
    job_title VARCHAR(255),
    seniority_level VARCHAR(255),
    education_level VARCHAR(255),
    work_location VARCHAR(255),
    newsletter_subscription VARCHAR(255),
    campaign_response_rate VARCHAR(255),
    tenure_years VARCHAR(255),
    event_attendance VARCHAR(255),
    influence_score VARCHAR(255),
    decision_maker_flag VARCHAR(255),
    preferred_contact_method VARCHAR(255),
    preferred_language VARCHAR(255),
    last_contact_date VARCHAR(255),
    next_followup_date VARCHAR(255),
    owner_representative VARCHAR(255),
    active_flag VARCHAR(255),
    data_source VARCHAR(255)
);

CREATE TABLE raw_companies (
    company_id VARCHAR(255),
    industry VARCHAR(255),
    company_size VARCHAR(255),
    annual_revenue_mtl VARCHAR(255), 
    marketing_spend_ktl VARCHAR(255),
    campaign_type VARCHAR(255),
    leads_generated VARCHAR(255),
    conversion_rate_pct VARCHAR(255),
    region VARCHAR(255),
    district VARCHAR(255),
    last_product_1 VARCHAR(255),
    last_product_2 VARCHAR(255),
    frequency_of_purchase VARCHAR(255),
    days_since_last_purchase VARCHAR(255),
    contract_status VARCHAR(255),
    total_purchases_last_year VARCHAR(255),
    payment_behavior VARCHAR(255),
    preferred_channel VARCHAR(255),
    sales_rep VARCHAR(255)
);

--Load Data into Raw Tables
SET GLOBAL local_infile = 1;

LOAD DATA LOCAL INFILE 'E:/DA/DA/Tableau - Marketing Campaign Performance/Dataset/employees_noisy_5234.csv' INTO TABLE raw_employees
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

LOAD DATA LOCAL INFILE 'E:/DA/DA/Tableau - Marketing Campaign Performance/Dataset/companies_noisy_734.csv' INTO TABLE raw_companies
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;
