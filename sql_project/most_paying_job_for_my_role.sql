-- i want to show the table that had the most paying job for my role which is data analytics --
-- first i will select the 

select job_via, salary_year_avg, salary_hour_avg, salary_rate from job_postings_fact 
WHERE job_title = 'Data Analyst' and salary_year_avg is not null
ORDER BY salary_year_avg DESC;

select * from skills_job_dim limit 100


