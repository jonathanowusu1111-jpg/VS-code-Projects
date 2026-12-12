SELECT *
FROM(
FROM january_jobs
UNION ALL
SELECT *
FROM february_jobs
UNION ALL 
SELECT * 
FROM march_jobs 
) AS quarter1_job_postings