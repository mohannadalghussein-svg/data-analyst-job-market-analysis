with most_demand_skill as (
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
count(job_id) as skill_count,
max(salary_year_avg) as most_paying_salary,
round(avg(salary_year_avg), 0) as average_salary,
round((
    (count(job_id) * 1.0 / max(count(job_id))over())*0.5
    +
    (avg(salary_year_avg)*1.0 / max(avg(salary_year_avg))over())*0.5
), 2)as skill_score
from most_demand_skill
group by required_skills
order by skill_score DESC;