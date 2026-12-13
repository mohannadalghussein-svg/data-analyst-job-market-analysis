-- i want to show the table that had the most paying job for my role which is data analytics --
-- first i will select the 

select 
jpf.job_id,
jpf.job_title,
cd.name as company_name,
cd.company_id,

salary_year_avg
 from job_postings_fact as jpf
 left join company_dim as cd on jpf.company_id = cd.company_id
WHERE job_title_short = 'Data Analyst' and salary_year_avg is not null
ORDER BY salary_year_avg DESC;

-- most paying jobs table --
select 
jpf.job_title_short,
max(salary_year_avg) as most_paying_salary,
round(avg(salary_year_avg), 2) as average_salary,
count(jpf.job_id) as total_jobs_posed
 from job_postings_fact as jpf
 left join company_dim as cd on jpf.company_id = cd.company_id
WHERE salary_year_avg is not null
GROUP BY jpf.job_title_short
ORDER BY most_paying_salary DESC;