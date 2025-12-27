SELECT *
FROM titanic_cleaned;

-- 1. How many passengers are in the dataset?
SELECT COUNT(DISTINCT passengerid) AS total_passengers
FROM titanic_cleaned;

-- 2. How many passengers survived vs did not survive?
SELECT
survived, COUNT(DISTINCT passengerid)
FROM titanic_cleaned
GROUP BY survived;

-- 3. What is the overall survival rate?
SELECT 
    ROUND(AVG(survived) * 100, 2) AS survival_rate_percent
FROM titanic_cleaned;

-- 4. What is the survival rate by gender?
SELECT 
    sex,
    ROUND(AVG(survived) * 100, 2) AS survival_rate
FROM titanic_cleaned
GROUP BY sex;

-- 5. Which gender had the highest survival count?
SELECT 
    sex,
    SUM(survived) AS survivors
FROM titanic_cleaned
GROUP BY sex;

-- 6. What percentage of total survivors were female?
SELECT 
    ROUND(
        SUM(CASE WHEN sex = 'female' AND survived = 1 THEN 1 ELSE 0 END)
        / SUM(survived) * 100, 2
    ) AS female_survivor_percentage
FROM titanic_cleaned;

-- 7. What is the survival rate by passenger class?
SELECT 
    pclass,
    ROUND(AVG(survived) * 100, 2) AS survival_rate
FROM titanic_cleaned
GROUP BY pclass
ORDER BY pclass;

-- 8. Class with highest survival rate
SELECT 
    pclass,
    ROUND(AVG(survived) * 100, 2) AS survival_rate
FROM titanic_cleaned
GROUP BY pclass
ORDER BY survival_rate DESC
LIMIT 1;

-- 9. Survival comparison: 1st vs 3rd class
SELECT 
    pclass,
    ROUND(AVG(survived) * 100, 2) AS survival_rate
FROM titanic_cleaned
WHERE pclass IN (1, 3)
GROUP BY pclass;

-- 10. Average age of survivors vs non-survivors
SELECT 
    survived,
    ROUND(AVG(age), 2) AS avg_age
FROM titanic_cleaned
GROUP BY survived;

-- 11 Survival rate by age group
SELECT 
    agegroup,
    ROUND(AVG(survived) * 100, 2) AS survival_rate
FROM titanic_cleaned
GROUP BY agegroup
ORDER BY survival_rate DESC;

-- 12. Age group with lowest survival rate
SELECT 
    agegroup,
    ROUND(AVG(survived) * 100, 2) AS survival_rate
FROM titanic_cleaned
GROUP BY agegroup
ORDER BY survival_rate ASC
LIMIT 1;

-- 13. Children vs adults survival
SELECT 
    CASE 
        WHEN agegroup = 'Child' THEN 'Child'
        ELSE 'Adult'
    END AS category,
    ROUND(AVG(survived) * 100, 2) AS survival_rate
FROM titanic_cleaned
GROUP BY category;

-- 14. Survival rate: alone vs with family
SELECT 
    isalone,
    ROUND(AVG(survived) * 100, 2) AS survival_rate
FROM titanic_cleaned
GROUP BY isalone;

-- 15. Family size vs survival
SELECT 
    familysize,
    ROUND(AVG(survived) * 100, 2) AS survival_rate
FROM titanic_cleaned
GROUP BY familysize
ORDER BY familysize;

-- 16. Family size with highest survival rate
SELECT 
    familysize,
    ROUND(AVG(survived) * 100, 2) AS survival_rate
FROM titanic_cleaned
GROUP BY familysize
ORDER BY survival_rate DESC
LIMIT 1;

-- 17. Average fare by survival status
SELECT 
    survived,
    ROUND(AVG(fare), 2) AS avg_fare
FROM titanic_cleaned
GROUP BY survived;

-- 18. Survival rate by fare category
SELECT 
    CASE
        WHEN fare < 10 THEN 'Low'
        WHEN fare BETWEEN 10 AND 30 THEN 'Medium'
        ELSE 'High'
    END AS fare_category,
    ROUND(AVG(survived) * 100, 2) AS survival_rate
FROM titanic_cleaned
GROUP BY fare_category;

-- 19. High-fare passengers survival rate
SELECT 
    ROUND(AVG(survived) * 100, 2) AS high_fare_survival_rate
FROM titanic_cleaned
WHERE fare > 30;

-- 20. Survival rate by embarkation port
SELECT 
    embarked,
    ROUND(AVG(survived) * 100, 2) AS survival_rate
FROM titanic_cleaned
GROUP BY embarked;

-- 21. Survivors count by port
SELECT 
    embarked,
    SUM(survived) AS survivors
FROM titanic_cleaned
GROUP BY embarked;

-- 22. Survival by class and gender
SELECT 
    pclass,
    sex,
    ROUND(AVG(survived) * 100, 2) AS survival_rate
FROM titanic_cleaned
GROUP BY pclass, sex
ORDER BY pclass, sex;

-- 23. Survival by class and gender
SELECT 
    pclass,
    agegroup,
    ROUND(AVG(survived) * 100, 2) AS survival_rate
FROM titanic_cleaned
GROUP BY pclass, agegroup
ORDER BY pclass;

-- 24. Survival by gender and traveling alone
SELECT 
    sex,
    isalone,
    ROUND(AVG(survived) * 100, 2) AS survival_rate
FROM titanic_cleaned
GROUP BY sex, isalone;

-- 25. Highest survival combination
SELECT 
    pclass,
    sex,
    agegroup,
    isalone,
    ROUND(AVG(survived) * 100, 2) AS survival_rate
FROM titanic_cleaned
GROUP BY pclass, sex, agegroup, isalone
ORDER BY survival_rate DESC
LIMIT 5;

-- 26. Age sanity check
SELECT MIN(age) AS min_age, MAX(age) AS max_age
FROM titanic_cleaned;

-- 27. Fare sanity check
SELECT MIN(fare) AS min_fare, MAX(fare) AS max_fare
FROM titanic_cleaned;

-- 28. Zero-fare passengers
SELECT COUNT(*) AS zero_fare_passengers
FROM titanic_cleaned
WHERE fare = 0;

-- 29. Duplicate passenger IDs
SELECT passengerid, COUNT(*)
FROM titanic_cleaned
GROUP BY passengerid
HAVING COUNT(*) > 1;

-- 30. Core KPIs
SELECT
    COUNT(*) AS total_passengers,
    SUM(survived) AS total_survivors,
    ROUND(AVG(survived) * 100, 2) AS survival_rate
FROM titanic_cleaned;

-- 31. Female survival rate
SELECT 
    ROUND(AVG(survived) * 100, 2) AS female_survival_rate
FROM titanic_cleaned
WHERE sex = 'female';

-- 32. First-class survival rate
SELECT 
    ROUND(AVG(survived) * 100, 2) AS first_class_survival_rate
FROM titanic_cleaned
WHERE pclass = 1;

-- 33. Children survival rate
SELECT 
    ROUND(AVG(survived) * 100, 2) AS children_survival_rate
FROM titanic_cleaned
WHERE agegroup = 'Child';

-- =====================================================
-- Titanic Survival Analysis
-- Author: Sagnik
-- Database: MySQL
-- Source: Kaggle Titanic Dataset (CC0)
-- =====================================================