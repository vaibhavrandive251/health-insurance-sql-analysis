CREATE DATABASE health_insurance_project;
USE health_insurance_project;

CREATE TABLE policy_data (
    age INT,
    sex VARCHAR(20),
    bmi FLOAT,
    children INT,
    smoker VARCHAR(10),
    region VARCHAR(50),
    charges FLOAT
);