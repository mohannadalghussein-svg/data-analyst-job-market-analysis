with skill_salary_data as (
select 
jpf.job_id as job_id,
sd.skills as required_skills,
jpf.salary_year_avg as salary_year_avg
 from job_postings_fact as jpf
 left join company_dim as cd on jpf.company_id = cd.company_id
 inner join skills_job_dim as sjd ON jpf.job_id = sjd.job_id
 inner join skills_dim as sd ON sjd.skill_id = sd.skill_id
WHERE job_title_short = 'Data Analyst' and salary_year_avg is not null
)
select required_skills,
count(job_id) as demand_count,
max(salary_year_avg) as most_paying_salary,
round(avg(salary_year_avg), 0) as average_salary
from skill_salary_data
group by required_skills
order by average_salary DESC;