SELECT j.title, c.name AS company, j.salary
FROM Jobs j
JOIN Companies c ON j.company_id = c.company_id;

SELECT u.name, j.title, a.status
FROM Applications a
JOIN Users u ON a.user_id = u.user_id
JOIN Jobs j ON a.job_id = j.job_id;

SELECT title,salary
FROM Jobs
ORDER BY salary DESC
LIMIT 1;

SELECT j.title, count(a.application_id) AS Total_Applications
FROM Applications a
JOIN Jobs j ON a.job_id = j.job_id
GROUP BY j.title;

SELECT status, COUNT(*) AS total 
FROM Applications
GROUP BY status;

SELECT EXTRACT(MONTH FROM applied_at) AS month,
       COUNT(*) AS Total_Applications
FROM Applications
GROUP BY month
ORDER BY month; 

SELECT COUNT(CASE WHEN status = 'shortlisted' THEN 1 END) * 100.0 /COUNT(*) AS Success_Rate
FROM Applications;

SELECT c.name, COUNT(j.job_id) AS Total_jobs
FROM Jobs j
JOIN Companies c ON j.company_id = c.company_id
GROUP BY c.name
ORDER BY Total_jobs DESC
LIMIT 1;