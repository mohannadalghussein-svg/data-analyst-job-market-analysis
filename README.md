# Data Analyst Job Market Analysis | SQL

## Introduction

This project explores the data analyst job market using SQL to identify high-paying job opportunities, the technical skills employers request, and the skills that offer a balance between demand and salary. My goal was to move beyond simple data retrieval and build a practical, data-driven framework for prioritizing skills to learn.

## Background

The analysis uses a relational job-posting dataset with four tables: `job_postings_fact`, `company_dim`, `skills_job_dim`, and `skills_dim`. The exported results contain 5,582 distinct job postings with reported annual salaries and 177 distinct skills in the aggregated skill analysis. I deliberately excluded postings without reported annual salaries to maintain a salary-reported study population. Therefore, demand in this project refers to recorded skill requirements within that population, not the entire job market.

The project answers five questions:

1. What are the top-paying jobs for Data Analysts?
2. What skills are required for the top-paying jobs?
3. What are the most in-demand skills?
4. Which skills are associated with the highest average salaries?
5. Which skills offer the best balance between demand and salary?

## Tools I Used

- **PostgreSQL / SQL:** filtering, joins, aggregation, CTEs, window functions and ranking by calculated scores.
- **Visual Studio Code:** writing and organizing SQL queries.
- **Git and GitHub:** version control and project publication.
- **CSV:** exporting query results for analysis and presentation.
- **Python (pandas and Matplotlib):** supplementary analysis and chart generation with AI assistance.

## The Analysis

All salary figures are presented as USD, assuming that is the source dataset's currency; the exports do not include a currency field. The following tables are calculated from the supplied CSV files, not live job-market data.

### 1. Top-paying jobs for Data Analysts

![Salary distribution](visualizations/01_salary_distribution.png)

![Top paying jobs](visualizations/02_top_paying_jobs.png)



[SQL query](sql_queries/1_top_paying_jobs.sql) · [CSV results](results/1_top_paying_jobs.csv)


I ranked job postings by their reported average annual salary, in descending order. The export includes all 5,582 ranked postings, rather than only the top ten. The table below displays the first ten.


| Company | Job title | Annual salary |
| --- | --- | --- |
| Mantys | Data Analyst | $650,000 |
| ЛАНИТ | Data base administrator | $400,000 |
| Illuminate Mission Solutions | HC Data Analyst , Senior | $375,000 |
| Torc Robotics | Director of Safety Data Analysis | $375,000 |
| Citigroup, Inc | Head of Infrastructure Management & Data Analytics - Financial... | $375,000 |
| Illuminate Mission Solutions | Sr Data Analyst | $375,000 |
| Care.com | Head of Data Analytics | $350,000 |
| Anthropic | Data Analyst | $350,000 |
| Meta | Director of Analytics | $336,500 |
| OpenAI | Research Scientist | $285,000 |


**Salary overview**


| Metric | Value |
| --- | --- |
| Job postings | 5,582 |
| Average salary | $93,775 |
| Median salary | $90,000 |
| Lowest salary | $25,000 |
| Highest salary | $650,000 |
| 25th percentile | $70,000 |
| 75th percentile | $111,175 |
| 90th percentile | $132,500 |
| Standard deviation | $34,029 |


**Key findings:** The median salary is $90,000, and 2,147 postings (38.5%) report at least $100,000. Approximately 82.5% fall between $50,000 (inclusive) and $125,000 (exclusive). The maximum of $650,000 is over seven times the median, and the distribution is right-skewed (skewness 2.31). Several leading postings have senior or leadership titles. These figures describe advertised salaries, not actual employee earnings.


<details>
<summary>View SQL query</summary>

```sql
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
WHERE job_title = 'Data Analyst' and salary_year_avg is not null
ORDER BY salary_year_avg DESC;
```

</details>


### 2. Skills required for the top-paying jobs

![Top job skills](visualizations/03_top_job_skills.png)



[SQL query](sql_queries/2_top_paying_job_skills.sql) · [CSV results](results/2_top_paying_job_skills.csv)


I used a CTE to select the ten highest-paying postings before joining them to the skill tables. This avoids limiting the result to ten skill rows rather than ten jobs. The exported result contains 34 job-skill records, representing 7 distinct postings and 21 distinct skills. Three of the top ten postings have no matching skill rows in the export (Mantys, Meta, and one Illuminate Mission Solutions posting).


| Skill | Distinct top-paying postings |
| --- | --- |
| Python | 4 |
| SQL | 3 |
| Tableau | 3 |
| R | 3 |
| Excel | 3 |
| Power BI | 2 |


Python appears in four of the seven matched postings, followed by SQL, Excel, R and Tableau with three each. Power BI appears twice. This highlights a mix of programming, querying and visualization tools, but the small sample prevents broad generalization.


<details>
<summary>View SQL query</summary>

```sql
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
```

</details>


### 3. Most in-demand skills

![Skill demand](visualizations/04_skill_demand.png)



[SQL query](sql_queries/3_most_in_demand_skills.sql) · [CSV results](results/3_most_in_demand_skills.csv)


I grouped skill records by skill name and counted their occurrences among postings with reported annual salaries. The export contains 177 skills.


| Skill | Demand count | Average annual salary |
| --- | --- | --- |
| SQL | 3,168 | $96,260 |
| Excel | 2,200 | $86,437 |
| Python | 1,885 | $101,280 |
| Tableau | 1,703 | $97,810 |
| R | 1,105 | $98,541 |
| Power BI | 1,075 | $92,008 |
| SAS | 1,040 | $93,298 |
| Word | 536 | $82,843 |
| PowerPoint | 531 | $88,136 |
| SQL Server | 354 | $95,681 |


SQL leads with 3,168 recorded requirements, followed by Excel (2,200), Python (1,885) and Tableau (1,703). SQL has approximately 44% more recorded requirements than Excel. The leading skills suggest that querying, spreadsheets, programming and visualization are complementary foundations. Counts represent job-skill records; one posting can require multiple skills.


<details>
<summary>View SQL query</summary>

```sql
-- ------------------------------------- --
with most_demand_skill as (
select 
jpf.job_id as job_id,
sd.skills as required_skills,
jpf.salary_year_avg as salary_year_avg
 from job_postings_fact as jpf
 left join company_dim as cd on jpf.company_id = cd.company_id
 inner join skills_job_dim as sjd ON jpf.job_id = sjd.job_id
 inner join skills_dim as sd ON sjd.skill_id = sd.skill_id
WHERE job_title = 'Data Analyst' and salary_year_avg is not null
)
select required_skills,
count(job_id) as demand_count,
max(salary_year_avg) as most_paying_salary,
round(avg(salary_year_avg), 0) as average_salary
from most_demand_skill
group by required_skills
order by demand_count DESC;
```

</details>


### 4. Top-paying skills

![Top skill salaries](visualizations/05_top_skill_salaries.png)



[SQL query](sql_queries/4_top_paying_skills.sql) · [CSV results](results/4_top_paying_skills.csv)


I calculated average and maximum annual salary for each skill and ranked the results by average salary.


| Skill | Demand count | Average annual salary |
| --- | --- | --- |
| SVN | 1 | $400,000 |
| Solidity | 1 | $179,000 |
| Couchbase | 1 | $160,515 |
| DataRobot | 1 | $155,486 |
| Golang | 2 | $155,000 |
| MXNet | 2 | $149,000 |
| dplyr | 3 | $147,633 |
| VMware | 1 | $147,500 |
| Twilio | 2 | $138,500 |
| GitLab | 7 | $134,126 |


The highest average belongs to SVN ($400,000), but it is based on just one posting. In fact, all of the top ten skills in this ranking have fewer than ten recorded requirements. Across the dataset, 73 of 177 skills have fewer than ten. A high average from a small sample should not be interpreted as a reliable salary premium.

**Supplementary view: skills with at least 10 recorded requirements**

![Salary minimum sample](visualizations/06_salary_minimum_sample.png)


This is an additional filter applied to the exported results, not a change to the original SQL query. Ten is an exploratory threshold, not a guarantee of statistical reliability.


| Skill | Demand count | Average annual salary |
| --- | --- | --- |
| Kafka | 41 | $129,999 |
| PyTorch | 20 | $125,226 |
| Perl | 20 | $124,686 |
| TensorFlow | 26 | $121,758 |
| Atlassian | 15 | $117,966 |
| Airflow | 73 | $116,692 |
| Cassandra | 12 | $115,623 |
| Scala | 61 | $115,185 |
| Confluence | 63 | $114,682 |
| Linux | 59 | $114,303 |


Kafka leads this filtered view with an average of $129,999 across 41 records. Airflow also stands out with $116,692 across 73 records. These associations do not establish that learning a particular skill causes a salary increase.


<details>
<summary>View SQL query</summary>

```sql
with skill_salary_data as (
select 
jpf.job_id as job_id,
sd.skills as required_skills,
jpf.salary_year_avg as salary_year_avg
 from job_postings_fact as jpf
 left join company_dim as cd on jpf.company_id = cd.company_id
 inner join skills_job_dim as sjd ON jpf.job_id = sjd.job_id
 inner join skills_dim as sd ON sjd.skill_id = sd.skill_id
WHERE job_title = 'Data Analyst' and salary_year_avg is not null
)
select required_skills,
count(job_id) as demand_count,
max(salary_year_avg) as most_paying_salary,
round(avg(salary_year_avg), 0) as average_salary
from skill_salary_data
group by required_skills
order by average_salary DESC;
```

</details>


### 5. Optimal skills: demand vs. salary

![Optimal skills](visualizations/07_optimal_skills.png)



[SQL query](sql_queries/5_optimal_skills_demand_vs_salary.sql) · [CSV results](results/5_optimal_skills_demand_vs_salary.csv)


To combine metrics with different units, I used max normalization. Each skill's demand count is divided by the highest demand count, and its average salary is divided by the highest skill-level average salary. I then assign a 50% weight to each normalized metric.

```text
Skill score = 0.5 × (skill demand / maximum skill demand)
            + 0.5 × (skill average salary / maximum skill average salary)
```

The maximum demand count is 3,168 and the maximum skill-level average salary is $400,000. The score is a relative index, not a probability or a percentage of job-market demand.


| Skill | Demand count | Average annual salary | Skill score |
| --- | --- | --- | --- |
| SQL | 3,168 | $96,260 | 0.62 |
| SVN | 1 | $400,000 | 0.50 |
| Excel | 2,200 | $86,437 | 0.46 |
| Python | 1,885 | $101,280 | 0.42 |
| Tableau | 1,703 | $97,810 | 0.39 |
| R | 1,105 | $98,541 | 0.30 |
| Power BI | 1,075 | $92,008 | 0.28 |
| SAS | 1,040 | $93,298 | 0.28 |
| Solidity | 1 | $179,000 | 0.22 |
| Couchbase | 1 | $160,515 | 0.20 |


SQL ranks first at 0.62, followed by SVN at 0.50, Excel at 0.46, Python at 0.42 and Tableau at 0.39. SVN's unexpectedly high rank exposes a weakness in the model: a single exceptional salary determines the normalization denominator and can give a rare skill a high score.

**Sensitivity analysis:** I recalculated the same model after restricting the exported data to skills with at least ten recorded requirements and recomputing both maxima. This is a supplementary calculation, not the original query output.

![Adjusted scores](visualizations/08_adjusted_scores.png)



| Skill | Demand count | Average annual salary | Recalculated score |
| --- | --- | --- | --- |
| SQL | 3,168 | $96,260 | 0.870 |
| Python | 1,885 | $101,280 | 0.687 |
| Excel | 2,200 | $86,437 | 0.680 |
| Tableau | 1,703 | $97,810 | 0.645 |
| R | 1,105 | $98,541 | 0.553 |
| Power BI | 1,075 | $92,008 | 0.524 |
| SAS | 1,040 | $93,298 | 0.523 |


SQL remains first, while Python moves ahead of Excel. Tableau, R, Power BI and SAS remain strong candidates. This illustrates why sample size and sensitivity testing matter when building a composite ranking. The original scores were rounded to two decimals; tied displayed scores may obscure small differences.


<details>
<summary>View SQL query</summary>

```sql
with most_demand_skill as (
select 
jpf.job_id as job_id,
sd.skills as required_skills,
jpf.salary_year_avg as salary_year_avg
 from job_postings_fact as jpf
 left join company_dim as cd on jpf.company_id = cd.company_id
 inner join skills_job_dim as sjd ON jpf.job_id = sjd.job_id
 inner join skills_dim as sd ON sjd.skill_id = sd.skill_id
WHERE job_title = 'Data Analyst' and salary_year_avg is not null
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
```

</details>


## What I Learned

- How to join relational tables and identify the correct level of detail before aggregating data.
- How to use CTEs to separate analytical steps, particularly selecting top jobs before joining skills.
- How to use `COUNT`, `AVG`, `MAX`, `GROUP BY` and `ORDER BY` to answer business questions.
- How window functions such as `MAX(COUNT(job_id)) OVER()` operate on aggregated results without collapsing the remaining rows.
- How multiplying by `1.0` prevents integer division in PostgreSQL, and how normalization makes different metrics comparable.
- How weighted scoring can combine competing objectives, and why the choice of weights, denominators and sample-size thresholds influences rankings.
- Why a technically correct query still needs scope checks, data validation and careful interpretation.

## Conclusions

SQL is the strongest foundational skill in this dataset, leading both the demand ranking and the original composite score. Excel, Python and Tableau also combine substantial demand with competitive average salaries. Specialized skills such as Kafka and Airflow show higher observed average salaries, but with much smaller samples. For a learner, the findings support building a foundation in SQL, Python, spreadsheets and visualization before exploring specialized technologies.

### Limitations and reproducibility

- The study excludes postings without reported annual salaries by design; results cannot represent the entire job market.
- The job export includes diverse titles (only 1,351 of 5,582 are exactly `Data Analyst`). The saved SQL files use `job_title` in queries 1, 3, 4 and 5 but `job_title_short` in the main query 2. The CSVs appear broader than an exact-title filter; the original database was not available to verify execution or reconcile this discrepancy. Before claiming full reproducibility, align the role filter and re-export all results.
- Skill counts are counts of joined records, assuming one record per job-skill pair. Missing skill links may exclude some postings from skill analyses.
- Geography, posting dates and experience requirements are not available in these exports. Currency is assumed, not independently verified.
- Salary associations are descriptive, not causal. Rare skills and extreme salaries can distort averages and composite scores.
- The relative links assume SQL files are stored in `sql_queries/` and CSVs in `results/`. Rename `1_top_paying_jobs(1).csv` to `1_top_paying_jobs.csv` when organizing the repository.
