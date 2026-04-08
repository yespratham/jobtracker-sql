Job Application Tracker (PostgreSQL Project)

Overview:-
This project is a relational database system built using PostgreSQL to track and analyze job applications. It allows users to store job details, manage application statuses, and generate useful insights from the data.

Features:-
1) Store user information and job applications
2) Maintain company and job details
3) Track application status (applied, rejected, shortlisted)
4) Analyze application trends and outcomes

Database Design:-
The database consists of the following tables:
1) Users: stores user details
2) Companies: stores company information
3) Jobs: stores job postings and associated companies
4) Applications: links users and jobs with application status and dates

The schema is designed using primary and foreign keys to maintain relationships between tables.

SQL Concepts Used:-
1) Joins to combine data from multiple tables
2) Group By and aggregation functions for analysis
3) Order By and Limit for sorting and filtering results
4) Date functions for time-based analysis
5) Conditional logic using CASE statements

Sample Analysis Queries:-
1) Retrieve jobs along with company names
2) Count total applications per user
3) Calculate number of applications per job
4) Analyze monthly application trends
5) Compute success rate based on shortlisted applications
6) Identify companies with the highest number of job postings

Tools Used:-
1) PostgreSQL
2) Visual Studio Code (SQLTools extension)

Learning Outcome:-
This project helped in understanding relational database design, working with structured data, and writing efficient SQL queries to solve practical problems.