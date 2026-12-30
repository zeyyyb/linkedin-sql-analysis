-- LinkedIn Job Postings: PostgreSQL schema
-- Data: companies_temiz.csv and job_postings_temiz.csv (cleaned version of the Kaggle LinkedIn Job Postings 2023 dataset)

CREATE TABLE companies (
    company_id    BIGINT PRIMARY KEY,
    name          TEXT,
    company_size  INTEGER,
    state         TEXT,
    country       TEXT,
    city          TEXT,
    zip_code      TEXT,
    address       TEXT,
    url           TEXT
);

-- No FOREIGN KEY on company_id: about 50 postings reference companies that are not in the companies table.
CREATE TABLE job_postings (
    job_id                      BIGINT PRIMARY KEY,
    company_id                  BIGINT,
    title                       TEXT,
    max_salary                  BIGINT,
    med_salary                  BIGINT,
    min_salary                  BIGINT,
    pay_period                  TEXT,
    formatted_work_type         TEXT,
    location                    TEXT,
    applies                     INTEGER,
    original_listed_time        BIGINT,
    remote_allowed              INTEGER,
    views                       INTEGER,
    job_posting_url             TEXT,
    application_url             TEXT,
    application_type            TEXT,
    expiry                      BIGINT,
    closed_time                 BIGINT,
    formatted_experience_level  TEXT,
    skills_desc                 TEXT,
    listed_time                 BIGINT,
    posting_domain              TEXT,
    sponsored                   INTEGER,
    work_type                   TEXT,
    currency                    TEXT,
    compensation_type           TEXT
);

-- Data was loaded with pgAdmin Import/Export (format: csv, header: yes, delimiter: ',').
