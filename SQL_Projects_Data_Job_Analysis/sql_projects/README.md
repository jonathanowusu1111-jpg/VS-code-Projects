# Introduction
Dive into the data job market. Focusing on data 
anaslsyt roles, this project explores top-paying 
jobs, in-demand skills, and where high demand meets hig salary in data analytics.

SQL queries? Check them out here: [SQL Project](../)

# Background
Driven by a quest to navigate the data analyst job
market more effectively, this project was born from a desire to pinpoint top-paid and in-demand 
skills, streamlining others work to find opyimal jobs.

Data halls from [SQL Project](../). It's packed with insights on job titles, salaries, location, and essential skills.

## The questions I wanted to answer through my SQL queries were:

1. What are the top=-paying data analysis jobs?
2. What skills are required for these top-paying jobs?
3. What skills are most in demand for data analyst
4. Which skills are associated with higher salaries?
5. What are the most optimal skills to learn?

# Tools I Used 
For my deep dive into the data analyst job market, I harnessed the power of several key tools:

- **SQL**: The backbone of my analysis, allowing me to query the database and unearth critical insights. 
- **PostrgresSQL**: The chosen database mangement system, ideal for handling the job posting data.
- **Visual Studio Code**: My go-to for database mangement and executing SQL queries.
- **Git & Github**: Essential for version control and sharing my SQL scripts and analysis, ensuring collaboration and projects tracking.

# The Analysis 
Each query for this project aimed at investigating specific aspects of the data analyst job market. 
Here's how I approached each question: 

### 1. Top paying Data Analyst Jobs
To identify the highest-paying roles I filtered data analyst position by average yearly salary and location, focusing on remote jobs. This query highlights the high paying opportunities in the field.

``` sql
SELECT 
  job_id, 
  job_title,
  job_location,
  job_schedule_type,
  salary_year_avg,
  job_posted_date,
  name AS company_name
FROM
    job_postings_fact
LEFT JOIN company_dim ON job_postings_fact.company_id = company_dim.company_id
WHERE
        job_title_short = 'Data Analyst' AND
        job_location = 'Anywhere' AND 
        salary_year_avg IS NOT NULL
        ORDER BY salary_year_avg DESC
        LIMIT 10
```
Here's the breakdown of the top data analyst jobs in 2023
- **Wide Salary Range**: Top 10 paying data analyst roles span from $184 000 to $650 000 indivating significant salary potential in the field.
- **Diverse Employers**: Companies like SmartAsset high salaries, showing a broad  interest across different industries.
- **Job Title Variety**: There's a high diversity in job titles, from Data Analyst to Director of Analystics , reflecting varied roles and specilization within data analytics.

``` sql
WITH top_paying_jobs AS (

    SELECT 
    job_id, 
    job_title,
    salary_year_avg,
    name AS company_name
    FROM
        job_postings_fact
    LEFT JOIN company_dim ON job_postings_fact.company_id = company_dim.company_id
    WHERE
            job_title_short = 'Data Analyst' AND
            job_location = 'Anywhere' AND 
            salary_year_avg IS NOT NULL
            ORDER BY salary_year_avg DESC
            LIMIT 10
)        

SELECT
    top_paying_jobs.*,
    skills
FROM top_paying_jobs
INNER JOIN skills_job_dim ON top_paying_jobs.job_id = skills_job_dim.job_id
INNER JOIN skills_dim ON skills_job_dim.skill_id = skills_dim.skill_id
ORDER BY    
    salary_year_avg DESC
```
### 2. Skills Required for Top-Paying Data Analyst Jobs

- **SQL is Essential:** SQL appears in all 10 of the highest-paying Data Analyst job postings, making it the most consistent skill across these positions.
- **Strong Demand for Programming:** Python and R appear frequently, suggesting that programming skills are valuable in higher-paying Data Analyst roles.
- **Cloud and Data Technologies:** Technologies such as AWS, Azure, Snowflake and Databricks also appear, highlighting the importance of cloud platforms and modern data tools.
- **Data Visualisation:** Tableau and Power BI feature in several postings, showing that the ability to analyse and present data is also important.

**Overall, the findings suggest that higher-paying Data Analyst positions often require a combination of SQL, programming, cloud technologies and data visualisation skills.**

```sql
SELECT 
    skills,
    COUNT(skills_job_dim.job_id) AS demand_count
FROM job_postings_fact
INNER JOIN skills_job_dim 
    ON job_postings_fact.job_id = skills_job_dim.job_id
INNER JOIN skills_dim 
    ON skills_job_dim.skill_id = skills_dim.skill_id
WHERE
    job_title_short = 'Data Analyst' AND
    job_work_from_home = TRUE
GROUP BY 
    skills
ORDER BY  
    demand_count DESC
LIMIT 5;
```
### 3. Most In-Demand Skills for Data Analysts

- **SQL Leads Demand:** SQL is the most in-demand skill, appearing in 7,291 job postings. This highlights the importance of database querying and data retrieval in Data Analyst roles.
- **Excel Remains Important:** Excel ranks second with 4,611 mentions, showing that spreadsheet skills remain highly relevant in data analytics.
- **Programming Skills:** Python ranks third with 4,330 mentions, demonstrating the importance of programming for data analysis and automation.
- **Visualisation Tools:** Tableau (3,745) and Power BI (2,609) also feature among the top five skills, highlighting the value employers place on data visualisation and reporting.

**Overall, the findings suggest that SQL, Excel and Python form an important technical foundation for Data Analysts, while Tableau and Power BI provide valuable data visualisation capabilities.**

```sql
SELECT 
    skills,
   ROUND(AVG(salary_year_avg), 0) AS avg_salary
FROM job_postings_fact
INNER JOIN skills_job_dim 
    ON job_postings_fact.job_id = skills_job_dim.job_id
INNER JOIN skills_dim 
    ON skills_job_dim.skill_id = skills_dim.skill_id
WHERE
    job_title_short = 'Data Analyst' 
    AND salary_year_avg IS NOT NULL
    AND job_work_from_home = TRUE
GROUP BY 
    skills
ORDER BY  
    avg_salary DESC
LIMIT 25;
```
### 4. Skills Associated with Higher Salaries

- **PySpark Ranks First:** PySpark has the highest average salary at $208,172 per year, suggesting that skills in large-scale data processing are valuable in higher-paying Data Analyst roles.
- **Development and Collaboration Tools:** Bitbucket ($189,155) and GitLab ($154,500) also rank highly, showing that software development and collaboration tools appear in well-paid job postings.
- **Data Processing and Machine Learning:** Tools such as Couchbase, DataRobot, Pandas, NumPy and Scikit-learn feature among the top 25 skills, highlighting the value of working with data-processing and machine-learning technologies.
- **Cloud and Data Platforms:** Databricks ($141,907) and Google Cloud Platform (GCP) ($122,500) also appear in the results, suggesting that cloud and data infrastructure knowledge can be valuable.

**Overall, the findings suggest that specialised data-processing technologies, programming tools and modern data platforms are associated with higher average salaries in the remote Data Analyst job postings analysed.**

```sql
WITH skills_demand AS (
SELECT 
    skills_dim.skill_id,
    skills_dim.skills,
    COUNT(skills_job_dim.job_id) AS demand_count
FROM job_postings_fact
INNER JOIN skills_job_dim 
    ON job_postings_fact.job_id = skills_job_dim.job_id
INNER JOIN skills_dim 
    ON skills_job_dim.skill_id = skills_dim.skill_id
WHERE
    job_title_short = 'Data Analyst'
    AND salary_year_avg IS NOT NULL
    AND job_work_from_home = TRUE
GROUP BY 
    skills_dim.skill_id
), average_salary AS (
SELECT 
    skills_job_dim.skill_id,
   ROUND(AVG(salary_year_avg), 0) AS avg_salary
FROM job_postings_fact
INNER JOIN skills_job_dim 
    ON job_postings_fact.job_id = skills_job_dim.job_id
INNER JOIN skills_dim 
    ON skills_job_dim.skill_id = skills_dim.skill_id
WHERE
    job_title_short = 'Data Analyst' 
    AND salary_year_avg IS NOT NULL
    AND job_work_from_home = TRUE
GROUP BY 
    skills_job_dim.skill_id
)

SELECT
    Skills_demand.skill_id,
    skills_demand.skills,
    demand_count,
    avg_salary
FROM
    skills_demand
INNER JOIN average_salary ON skills_demand.skill_id = average_salary.skill_id
ORDER BY 
    demand_count DESC,
    avg_salary DESC
LIMIT 25 
```
### 5. Most Optimal Skills to Learn for Data Analysts

- **SQL Has the Highest Demand:** SQL leads with 398 job postings and an average salary of $97,237. This makes it one of the most valuable foundational skills for Data Analysts.
- **Excel Remains Relevant:** Excel appears in 256 job postings, with an average salary of $87,288, showing that spreadsheet skills continue to be important.
- **Python and Tableau Are Strong Choices:** Python appears in 236 postings with an average salary of $101,397, while Tableau appears in 230 postings with an average salary of $99,288. Both combine relatively high demand with competitive salaries.
- **Power BI Is Also Valuable:** Power BI appears in 110 postings, with an average salary of $97,431, making it another useful skill for data visualisation and reporting.
- **Specialised Tools Offer Higher Salary Averages:** Snowflake has an average salary of $112,948 across 37 postings, while Azure averages $111,225 across 34 postings. Although their demand is lower than SQL or Python, they offer promising salary figures.

**Overall, the findings suggest that SQL, Excel, Python, Tableau and Power BI are strong skills to prioritise because of their relatively high demand. Once these foundations are established, learning tools such as Snowflake and cloud platforms like Azure can help expand technical capabilities and potentially improve earning opportunities.**


