CREATE DATABASE job_tracker;

SELECT current_database();

CREATE TABLE Users (
    user_id SERIAL PRIMARY KEY,
    name varchar(100),
    email varchar(100) UNIQUE
);

SELECT * FROM Users;

CREATE TABLE Companies (
    company_id SERIAL PRIMARY KEY,
    name varchar(100),
    location varchar(100)
);

SELECT * FROM Companies;

CREATE TABLE Jobs (
    job_id SERIAL PRIMARY KEY,
    title varchar(100),
    company_id INT,
    salary INT,
    FOREIGN KEY (company_id) REFERENCES Companies(company_id)
);

SELECT * FROM Jobs;

CREATE TABLE Applications (
    application_id SERIAL PRIMARY KEY,
    user_id INT,
    job_id INT,
    status varchar(20),
    applied_at DATE,
    FOREIGN KEY (user_id) REFERENCES Users(user_id),
    FOREIGN KEY (job_id) REFERENCES Jobs(job_id)
);

SELECT * FROM Applications;

INSERT INTO Users (name, email)
VALUES
('Pratham','pratham@gmail.com'),
('Sneha','sneha@gmail.com'),
('Anjali','anjali@gmail.com');

INSERT INTO Companies (name, location)
VALUES
('Google','Bangalore'),
('Amazon','Hyderabad'),
('Microsoft','Pune');   

INSERT INTO Jobs (title, company_id, salary)
VALUES
('Software Engineer',1,1000000),
('Data Scientist',2,1100000),
('Data Analyst',1,1200000),
('Cloud Engineer',3,900000);

INSERT INTO Applications (user_id,job_id,status,applied_at)
VALUES
(1,1,'applied','2026-04-01'),
(1,2,'rejected','2026-04-05'),
(2,1,'shortlisted','2026-01-25'),
(3,3,'applied','2025-12-15'),
(2,4,'applied','2026-02-20');