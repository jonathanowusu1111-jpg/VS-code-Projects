SELECT
    job_id,
    job_title_short,
    salary_year_avg,
    job_location,
    CASE
        WHEN salary_year_avg >= 100000 THEN 'high salary'
        WHEN salary_year_avg >= 60000 AND salary_year_avg < 100000 THEN 'Standard salary'
        WHEN salary_year_avg < 60000 THEN 'Low salary'
    END AS salary_category
FROM job_postings_fact
WHERE job_title_short = 'Data Analyst'
    AND salary_year_avg IS NOT NULL
ORDER BY salary_year_avg DESC;