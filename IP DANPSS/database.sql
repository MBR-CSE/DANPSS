CREATE TABLE student (
    student_id INT  PRIMARY KEY,
    name VARCHAR(100),
    email VARCHAR(100),
    password VARCHAR(100),
    skills VARCHAR(200)
);

CREATE TABLE job (
    job_id INT  PRIMARY KEY,
    title VARCHAR(100),
    company VARCHAR(100)
);

CREATE TABLE application (
    app_id INT  PRIMARY KEY,
    student_id INT,
    job_id INT,
    status VARCHAR(50)
);

INSERT INTO job(title, company) VALUES
('Software Engineer', 'Google'),
('Java Developer', 'TCS'),
('Web Developer', 'Infosys');