CREATE TABLE public.skills_job_staging (
    job_id INT,
    skill_id INT
);

COPY public.skills_job_staging
FROM 'D:\data A\finrst project\csv_files\skills_job_dim.csv'
WITH (
    FORMAT csv,
    HEADER true,
    DELIMITER E'\t',
    ENCODING 'UTF8'
);

SELECT job_id, skill_id, COUNT(*) AS repetitions
FROM public.skills_job_staging
GROUP BY job_id, skill_id
HAVING COUNT(*) > 1
ORDER BY repetitions DESC;

SELECT
    COUNT(*) AS total_rows,
    COUNT(DISTINCT (job_id, skill_id)) AS unique_rows,
    COUNT(*) - COUNT(DISTINCT (job_id, skill_id)) AS duplicate_rows
FROM public.skills_job_staging;

SELECT COUNT(*) AS missing_jobs
FROM public.skills_job_staging AS s
LEFT JOIN public.job_postings_fact AS j
    ON s.job_id = j.job_id
WHERE j.job_id IS NULL;

INSERT INTO public.skills_job_dim (job_id, skill_id)
SELECT DISTINCT job_id, skill_id
FROM public.skills_job_staging;

SELECT COUNT(*) FROM public.skills_job_dim;
SELECT
    COUNT(*) AS total_rows,
    COUNT(DISTINCT (job_id, skill_id)) AS unique_rows,
    COUNT(*) - COUNT(DISTINCT (job_id, skill_id)) AS duplicate_rows
FROM public.skills_job_dim;