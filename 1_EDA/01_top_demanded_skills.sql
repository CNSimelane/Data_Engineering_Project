/*
 Question: What are the most in-demand skills for data engineers?
 -Identify the top 10 in-demand skills for data engineers
 -Focus on South Africa postings
 -Why? Retrieves the top 10 skills with the highest demand in South Africa Providing insights into the most
 valuabl skills.
 
 */
SELECT sd.skills,
    COUNT(jpf.*) AS demand_count
FROM job_postings_fact AS jpf
    INNER JOIN skills_job_dim AS sdj ON jpf.job_id = sdj.job_id
    INNER JOIN skills_dim AS sd ON sdj.skill_id = sd.skill_id
WHERE jpf.job_title_short = 'Data Engineer'
    AND jpf.job_country = 'South Africa'
GROUP BY sd.skills
ORDER BY demand_count DESC
LIMIT 10;
/*
 ┌────────────┬──────────────┐
 │   skills   │ demand_count │
 │  varchar   │    int64     │
 ├────────────┼──────────────┤
 │ sql        │         4145 │
 │ python     │         3145 │
 │ aws        │         2247 │
 │ azure      │         2233 │
 │ spark      │         1393 │
 │ java       │          954 │
 │ hadoop     │          906 │
 │ power bi   │          894 │
 │ ssis       │          868 │
 │ sql server │          778 │
 └────────────┴──────────────┘
 
 The Data shows that Sql and Python are the most Demand skills for Data Engineers
 - With Cloud platforms like Azure and Aws being very important to have as a data Engineer
 *?