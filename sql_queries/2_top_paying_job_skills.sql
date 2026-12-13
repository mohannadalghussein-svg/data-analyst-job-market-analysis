select 
cd.company_id,
cd.name as company_name,
jpf.job_title,
sd.skills required_skills,
salary_year_avg,
salary_rate
 from job_postings_fact as jpf
 left join company_dim as cd on jpf.company_id = cd.company_id
 inner join skills_job_dim as sjd ON jpf.job_id = sjd.job_id
 inner join skills_dim as sd ON sjd.skill_id = sd.skill_id
WHERE job_title = 'Data Analyst' and salary_year_avg is not null
ORDER BY salary_year_avg DESC;

WITH top_paying_jobs AS (
    SELECT
        jpf.job_id,
        jpf.job_title,
        cd.name AS company_name,
        jpf.salary_year_avg
    FROM job_postings_fact AS jpf
    LEFT JOIN company_dim AS cd
        ON jpf.company_id = cd.company_id
    WHERE jpf.job_title_short = 'Data Analyst'
        AND jpf.salary_year_avg IS NOT NULL
    ORDER BY jpf.salary_year_avg DESC
    LIMIT 10
)SELECT
    top_paying_jobs.*,
    sd.skills AS required_skills
FROM top_paying_jobs
INNER JOIN skills_job_dim AS sjd
    ON top_paying_jobs.job_id = sjd.job_id
INNER JOIN skills_dim AS sd
    ON sjd.skill_id = sd.skill_id
ORDER BY salary_year_avg DESC;