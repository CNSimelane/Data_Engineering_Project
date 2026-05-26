/*
 Question: What are highest paying skills for data engineers?
 -Calculate the median salary for each skills required in data engineer postions
 -In South Africa
 -Include skill frequency to identify both salary and demand
 */
SELECT sd.skills,
    MEDIAN(jpf.salary_year_avg) AS median_salary,
    COUNT(jpf.*) AS demand_count
FROM job_postings_fact AS jpf
    INNER JOIN skills_job_dim AS sdj ON jpf.job_id = sdj.job_id
    INNER JOIN skills_dim AS sd ON sdj.skill_id = sd.skill_id
WHERE jpf.job_title_short = 'Data Engineer'
    AND jpf.job_country = 'South Africa'
GROUP BY sd.skills,
    jpf.salary_year_avg
ORDER BY median_salary DESC
LIMIT 25;
/*
 ┌────────────┬───────────────┬──────────────┐
 │   skills   │ median_salary │ demand_count │
 │  varchar   │    double     │    int64     │
 ├────────────┼───────────────┼──────────────┤
 │ oracle     │      249000.0 │            1 │
 │ hadoop     │      249000.0 │            1 │
 │ sql        │      249000.0 │            1 │
 │ azure      │      249000.0 │            1 │
 │ aws        │      159500.0 │            1 │
 │ sql server │      159500.0 │            1 │
 │ sql        │      159500.0 │            1 │
 │ oracle     │      159500.0 │            1 │ 
 │ ssis       │      157000.0 │            1 │
 │ sql server │      157000.0 │            1 │
 │ sql        │      157000.0 │            1 │
 │ postgresql │      157000.0 │            1 │
 │ snowflake  │      157000.0 │            1 │
 │ azure      │      157000.0 │            1 │
 │ aws        │      157000.0 │            1 │
 │ jira       │      157000.0 │            1 │
 │ db2        │      157000.0 │            1 │
 │ sas        │      157000.0 │            2 │
 │ t-sql      │      157000.0 │            1 │
 │ python     │      157000.0 │            1 │
 │ mongodb    │      157000.0 │            2 │
 │ dax        │      157000.0 │            1 │
 │ java       │      157000.0 │            1 │
 │ sas        │      155500.0 │            2 │
 │ sql        │      155500.0 │            1 │
 └────────────┴───────────────┴──────────────┘
 */