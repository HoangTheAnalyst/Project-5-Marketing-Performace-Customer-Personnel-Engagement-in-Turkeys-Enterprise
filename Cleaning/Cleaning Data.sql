--Trim and Lowercase stagging_tables

UPDATE stagging_employees
SET department = LOWER(TRIM(department)),
    company_id = LOWER(TRIM(company_id)),
    job_title = LOWER(TRIM(job_title)),
    seniority_level = LOWER(TRIM(seniority_level)),
    education_level = LOWER(TRIM(education_level)),
    work_location = LOWER(TRIM(work_location)),
    newsletter_subscription = LOWER(TRIM(newsletter_subscription)),
    campaign_response_rate = LOWER(TRIM(campaign_response_rate)),
    tenure_years = LOWER(TRIM(tenure_years)),
    event_attendance = LOWER(TRIM(event_attendance)),
    influence_score = LOWER(TRIM(influence_score)),
    decision_maker_flag = LOWER(TRIM(decision_maker_flag)),
    preferred_contact_method = LOWER(TRIM(preferred_contact_method)),
    preferred_language = LOWER(TRIM(preferred_language)),
    last_contact_date = LOWER(TRIM(last_contact_date)),
    next_followup_date = LOWER(TRIM(next_followup_date)),
    active_flag = LOWER(TRIM(active_flag)),
    data_source = LOWER(TRIM(data_source));

UPDATE stagging_companies
SET company_id = LOWER(TRIM(company_id)),
    industry = LOWER(TRIM(industry)),
    company_size = LOWER(TRIM(company_size)),
    annual_revenue_mtl = LOWER(annual_revenue_mtl), 
    marketing_spend_ktl = LOWER(marketing_spend_ktl),
    campaign_type = LOWER(campaign_type),
    leads_generated = LOWER(TRIM(leads_generated)),
    conversion_rate_pct = LOWER(TRIM(conversion_rate_pct)),
    region = LOWER(TRIM(region)),
    district = LOWER(TRIM(district)),
    last_product_1 = LOWER(TRIM(last_product_1)),
    last_product_2 = LOWER(TRIM(last_product_2)),
    frequency_of_purchase = LOWER(TRIM(frequency_of_purchase)),
    days_since_last_purchase = LOWER(TRIM(days_since_last_purchase)),
    contract_status = LOWER(TRIM(contract_status)),
    total_purchases_last_year = LOWER(TRIM(total_purchases_last_year)),
    payment_behavior = LOWER(TRIM(payment_behavior)),
    preferred_channel = LOWER(TRIM(preferred_channel)); 


--Standardize and Clean Data in Staging Tables
UPDATE stagging_employees
SET department = CASE
    WHEN department REGEXP '^M.*g|ark' THEN 'Marketing'
    WHEN department REGEXP '^P.*n|duc' THEN 'Production'
    WHEN department REGEXP '^M.*t' THEN 'Management'
    WHEN department REGEXP '^Q|ality' THEN 'Quality'
    WHEN department REGEXP '^E' THEN 'Engineering'
    WHEN department REGEXP '^O|^bp' THEN 'Operations'
    WHEN department REGEXP '^S|^ales$' THEN 'Sales'
    WHEN department REGEXP '^P|^rocurement' THEN 'Procurement'
    ELSE department
END;
UPDATE stagging_employees
SET education_level = CASE
    WHEN education_level is null or education_level = '' THEN 'unknown'
    ELSE education_level
END;
UPDATE stagging_employees
SET newsletter_subscription = CASE 
    WHEN newsletter_subscription IS NULL or newsletter_subscription = '' THEN 'unknown'
    ELSE newsletter_subscription
END;

UPDATE stagging_employees
SET campaign_response_rate = NULLIF(campaign_response_rate, '');
UPDATE stagging_employees
SET campaign_response_rate = TRIM(TRAILING '%' FROM campaign_response_rate);

UPDATE stagging_employees
SET tenure_years = NULLIF(NULLIF(tenure_years,'n/a'),'');


UPDATE stagging_employees
SET event_attendance = NULLIF(NULLIF(event_attendance,'n/a'),'');

UPDATE stagging_employees
SET preferred_contact_method = CASE
    WHEN preferred_contact_method REGEXP 'm.*l|e.*a' THEN 'email'
    WHEN preferred_contact_method REGEXP '^l|in$' THEN 'linkedin'
    WHEN preferred_contact_method REGEXP '^p|ne$' THEN 'phone'
    WHEN preferred_contact_method REGEXP 've|evnts' THEN 'event'
    WHEN TRIM(preferred_contact_method) = '' OR preferred_contact_method IS NULL THEN 'unknown'
    ELSE preferred_contact_method
END;

UPDATE stagging_employees
SET preferred_language = CASE
    WHEN preferred_language REGEXP '^e|ng' THEN 'english'
    WHEN preferred_language REGEXP '^t|ur' THEN 'turkish'
    WHEN preferred_language = '' OR preferred_language IS NULL THEN 'unknown'
    ELSE preferred_language
END;

UPDATE stagging_employees
SET data_source = CASE
    WHEN data_source REGEXP '^c|rm' THEN 'crm'
    WHEN data_source REGEXP '^l|ke' THEN 'linkedin'
    WHEN data_source REGEXP '^w|ar$' THEN 'webinar'
    WHEN data_source REGEXP '^f|ir$' THEN 'fair'
    WHEN data_source REGEXP '^em|gn$' THEN 'email campaign'
    WHEN data_source REGEXP '^[[:space:]]+$' OR data_source = '' THEN 'other'
    ELSE data_source
END;

UPDATE stagging_companies
SET industry = CASE
    WHEN industry REGEXP '(?i)m.*h.*ne.*bu' THEN 'Machine building'
    WHEN industry REGEXP '(?i)aero' THEN 'Aerospace'
    WHEN industry REGEXP '(?i)^spa[be|ce]' THEN 'Space'
    WHEN industry REGEXP '(?i)^veh' THEN 'Vehicles'
    WHEN industry REGEXP '(?i)utili' THEN 'Utilities'
    WHEN industry REGEXP '(?i)bu[i|l]ld' THEN 'Buildings'
    WHEN industry REGEXP '(?i)fo.*d' THEN 'Food & beverage'
    WHEN industry REGEXP '(?i)resid' THEN 'Residential'
    WHEN industry REGEXP '(?i)oil.*gas' THEN 'Oil & gas'
    WHEN industry REGEXP '(?i)min.*met' THEN 'Mining, metals & minerals'
    WHEN industry REGEXP '(?i)dat.*cen' THEN 'Data centres'
    WHEN industry REGEXP '(?i)health' THEN 'Healthcare'
    ELSE industry
END;

UPDATE stagging_companies
SET annual_revenue_mtl = NULLIF(annual_revenue_mtl, '');

UPDATE stagging_companies
SET marketing_spend_ktl = TRIM(TRAILING '000' FROM TRIM(TRAILING 'k' FROM marketing_spend_ktl));
UPDATE stagging_companies
SET marketing_spend_ktl = NULLIF(marketing_spend_ktl, '');

UPDATE stagging_companies
SET campaign_type = CASE
    WHEN campaign_type REGEXP '^s|em$' THEN 'sem'
    WHEN campaign_type REGEXP '^em|il' THEN 'email'
    WHEN campaign_type REGEXP '^tr|w$' THEN 'trade show'
    WHEN campaign_type REGEXP '^l|ads$' THEN 'linkedin ads'
    WHEN campaign_type REGEXP '^co|ng' THEN 'content marketing'
    WHEN campaign_type REGEXP '^w|r$' THEN 'webinar'
    ELSE campaign_type
END;

UPDATE stagging_companies
SET leads_generated = NULLIF(leads_generated, '');
UPDATE stagging_companies
SET conversion_rate_pct = NULLIF(conversion_rate_pct, '');
UPDATE stagging_companies
SET region = CASE
    WHEN region REGEXP 'ist.*bul' THEN 'istanbul'
    WHEN region REGEXP 'zmir|izmr' THEN 'izmir'
    WHEN region REGEXP '^ank' THEN 'ankara'
    WHEN region REGEXP 'guldak|uqdak' THEN 'zonguldak'
    WHEN region REGEXP '^antal' THEN 'antalya'
    WHEN region REGEXP 'urs|busa' THEN 'bursa'
    WHEN region REGEXP 'kay' THEN 'kayseri'
    WHEN region REGEXP '^kon[ya]' THEN 'konya'
    WHEN region REGEXP 'koc' THEN 'kocaeli'
    WHEN region REGEXP 'dana$' THEN 'adana'
    WHEN region REGEXP 'eski' THEN 'eskisehir'
    WHEN region REGEXP 'sak' THEN 'sakarya'
    ELSE region
END;
UPDATE stagging_companies
SET district = CASE
    WHEN district REGEXP '^[[:space:]\xA0]+$' OR district = '' THEN NULL
    WHEN district REGEXP 'i[hzm]mt|ihmit' THEN 'izmit'
    WHEN district REGEXP 'muratpasa|pasc$' THEN 'muratpasa'
    WHEN district REGEXP 'osma[no]gazi|osmanazi' THEN 'osmangazi'
    WHEN district REGEXP 'm[elik]+gazi|melikazi' THEN 'melikgazi'
    WHEN district REGEXP 'serd[ikv]+an|setdivan' THEN 'serdivan'
    WHEN district REGEXP 'yenimah[alcle]+' THEN 'yenimahalle'
    WHEN district REGEXP '^gebze|^ebze' THEN 'gebze'
    WHEN district REGEXP 't[epb]+asi' THEN 'tepebasi'
    WHEN district REGEXP 'ko[zl]+u|koblu' THEN 'kozlu'
    WHEN district REGEXP '^meram|^meam' THEN 'meram'
    WHEN district REGEXP '^kepez|^kepbz' THEN 'kepez'
    WHEN district REGEXP '^seyh[ain]+' THEN 'seyhan'
    WHEN district REGEXP '^cey' THEN 'ceyhan'
    WHEN district REGEXP '^ari' THEN 'arifiye'
    WHEN district REGEXP '^eti' THEN 'etimesgut'
    WHEN district REGEXP '^cig' THEN 'cigli'
    WHEN district REGEXP 'korf' THEN 'korfez'
    WHEN district REGEXP '^kar[sy]' THEN 'karsiyaka'
    WHEN district REGEXP 'atas' THEN 'atasehir'
    WHEN district REGEXP '^kon' THEN 'konak'
    WHEN district REGEXP 'cank' THEN 'cankaya'
    WHEN district REGEXP 'selc' THEN 'selcuklu'
    WHEN district REGEXP 'sari' THEN 'sariyer'
    WHEN district REGEXP '^kart' THEN 'kartal'
    WHEN district REGEXP 'odun' THEN 'odunpazari'
    WHEN district REGEXP 'koca' THEN 'kocasinan'
    WHEN district REGEXP 'nilu' THEN 'nilufer'
    WHEN district REGEXP 'mamak' THEN 'mamak'
    WHEN district REGEXP 'yild' THEN 'yildirim'
    WHEN district REGEXP 'eregl' THEN 'eregli'
    WHEN district REGEXP 'born' THEN 'bornova'
    WHEN district IS NULL OR district = '' THEN 'unknown'
    ELSE district
END;
UPDATE stagging_companies
SET days_since_last_purchase = NULLIF(NULLIF(days_since_last_purchase, 'n/a'), ''); 
UPDATE stagging_companies
SET total_purchases_last_year = NULLIF(NULLIF(total_purchases_last_year, 'n/a'), '');
UPDATE stagging_companies
SET preferred_channel = CASE
    WHEN preferred_channel IS NULL OR preferred_channel = '' THEN 'unknown'
    ELSE preferred_channel
END;
UPDATE stagging_companies
SET preferred_channel = CASE
    WHEN payment_behavior IS NULL OR payment_behavior = '' THEN 'unknown'
    ELSE payment_behavior
END;

DELETE e  
FROM stagging_employees e
LEFT JOIN stagging_companies c ON e.company_id = c.company_id
WHERE c.company_id IS NULL;

--Create Clean Tables and Load Cleaned Data from Staging Tables
CREATE TABLE clean_companies (
    company_id VARCHAR(10) PRIMARY KEY,
    industry VARCHAR(50),
    company_size VARCHAR(20),
    annual_revenue_mtl DECIMAL(5,1), 
    marketing_spend_ktl INT,
    campaign_type VARCHAR(20),
    leads_generated INT,
    conversion_rate_pct DECIMAL(5,1),
    region VARCHAR(20),
    district VARCHAR(20),
    last_product_1 VARCHAR(50),
    last_product_2 VARCHAR(50),
    frequency_of_purchase VARCHAR(20),
    days_since_last_purchase INT,
    contract_status VARCHAR(20),
    total_purchases_last_year INT,
    payment_behavior VARCHAR(20),
    preferred_channel VARCHAR(20)
);

CREATE TABLE clean_employees (
    employee_id VARCHAR(20),
    department VARCHAR(50),
    company_id VARCHAR(10),
    FOREIGN KEY (company_id) 
    REFERENCES clean_companies(company_id),
    seniority_level VARCHAR(10),
    education_level VARCHAR(30),
    work_location VARCHAR(10),
    newsletter_subscription VARCHAR(10),
    campaign_response_rate INT,
    tenure_years INT,
    event_attendance INT,
    decision_maker_flag VARCHAR(5),
    preferred_contact_method VARCHAR(20),
    preferred_language VARCHAR(10),
    last_contact_date DATE,
    next_followup_date DATE,
    active_flag VARCHAR(5),
    data_source VARCHAR(20)
);
INSERT INTO clean_companies SELECT
    company_id,
    industry,
    company_size,
    CAST(annual_revenue_mtl AS DECIMAL(5,1)), 
    CAST(marketing_spend_ktl AS SIGNED),
    campaign_type,
    CAST(leads_generated AS SIGNED),
    CAST(conversion_rate_pct AS DECIMAL(5,1)),
    region,
    district,
    last_product_1,
    last_product_2,
    frequency_of_purchase,
    CAST(days_since_last_purchase AS SIGNED),
    contract_status,
    CAST(total_purchases_last_year AS SIGNED),
    payment_behavior,
    preferred_channel
FROM stagging_companies;


INSERT INTO clean_employees SELECT
    employee_id,
    department,
    company_id,
    seniority_level,
    education_level,
    work_location,
    newsletter_subscription,
    CAST(campaign_response_rate AS SIGNED),
    CAST(tenure_years AS SIGNED),
    CAST(event_attendance AS SIGNED),
    decision_maker_flag,
    preferred_contact_method,
    preferred_language,
    STR_TO_DATE(NULLIF(last_contact_date, 'unknown'), '%Y-%m-%d'),
    STR_TO_DATE(NULLIF(next_followup_date, 'unknown'), '%Y-%m-%d'),
    active_flag,
    data_source
FROM stagging_employees;