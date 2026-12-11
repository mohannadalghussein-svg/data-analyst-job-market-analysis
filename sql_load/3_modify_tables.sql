COPY company_dim
FROM 'D:\data A\finrst project\csv_files\company_dim.csv'
WITH (FORMAT csv, HEADER true, DELIMITER E'\t', ENCODING 'UTF8');

COPY skills_dim
FROM 'D:\data A\finrst project\csv_files\skills_dim.csv'
WITH (FORMAT csv, HEADER true, DELIMITER E'\t', ENCODING 'UTF8');

COPY job_postings_fact
FROM 'D:\data A\finrst project\csv_files\job_postings_fact.csv'
WITH (FORMAT csv, HEADER true, DELIMITER E'\t', ENCODING 'UTF8');

COPY skills_job_dim
FROM 'D:\data A\finrst project\csv_files\skills_job_dim.csv'
WITH (FORMAT csv, HEADER true, DELIMITER E'\t', ENCODING 'UTF8');


--drop all tables if they exist
/*
DROP TABLE IF EXISTS public.company_dim CASCADE;
DROP TABLE IF EXISTS public.skills_dim CASCADE;
DROP TABLE IF EXISTS public.job_postings_fact CASCADE;
DROP TABLE IF EXISTS public.skills_job_dim CASCADE;
 */

COPY public.company_dim
FROM 'D:\data A\finrst project\csv_files\company_dim.csv'
WITH (
    FORMAT csv,
    HEADER true,
    DELIMITER E'\t',
    ENCODING 'UTF8'
);
SELECT COUNT(*) FROM public.company_dim;

COPY public.skills_dim
FROM 'D:\data A\finrst project\csv_files\skills_dim.csv'
WITH (
    FORMAT csv,
    HEADER true,
    DELIMITER E'\t',
    ENCODING 'UTF8'
);
SELECT COUNT(*) FROM public.skills_dim;

COPY public.job_postings_fact
FROM 'D:\data A\finrst project\csv_files\job_postings_fact.csv'
WITH (
    FORMAT csv,
    HEADER true,
    DELIMITER E'\t',
    ENCODING 'UTF8'
);
SELECT COUNT(*) FROM public.job_postings_fact;

COPY public.skills_job_dim
FROM 'D:\data A\finrst project\csv_files\skills_job_dim.csv'
WITH (
    FORMAT csv,
    HEADER true,
    DELIMITER E'\t',
    ENCODING 'UTF8'
);
SELECT COUNT(*) FROM public.skills_job_dim;