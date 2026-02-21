-- Total Customers
SELECT COUNT(*) FROM policy_data;

-- Average Charges
SELECT ROUND(AVG(charges),2) FROM policy_data;

-- Smoker Impact
SELECT smoker,
       COUNT(*) AS total_customers,
       ROUND(AVG(charges),2) AS avg_charges
FROM policy_data
GROUP BY smoker;

-- BMI Segmentation
SELECT 
    CASE 
        WHEN bmi < 18.5 THEN 'Underweight'
        WHEN bmi BETWEEN 18.5 AND 24.9 THEN 'Normal'
        WHEN bmi BETWEEN 25 AND 29.9 THEN 'Overweight'
        ELSE 'Obese'
    END AS bmi_category,
    ROUND(AVG(charges),2) AS avg_charges
FROM policy_data
GROUP BY bmi_category;

-- Age Group Analysis
SELECT 
    CASE
        WHEN age < 30 THEN 'Young'
        WHEN age BETWEEN 30 AND 50 THEN 'Middle Age'
        ELSE 'Senior'
    END AS age_group,
    ROUND(AVG(charges),2) AS avg_charges
FROM policy_data
GROUP BY age_group;