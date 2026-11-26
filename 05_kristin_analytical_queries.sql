-- Kristin Pondexter: queries Q1, Q2.1 and Q3.1 from the final report.
USE ems_project;
-- Q1: mortality by race/ethnicity (unadjusted)
SELECT d.race_ethnicity AS Race_Ethnicity, COUNT(*) AS Total_Patients,
 SUM(e.d30) AS Total_Deaths, ROUND(AVG(e.d30)*100,2) AS Mortality_Rate
FROM EMS_Encounter e INNER JOIN Demographic d ON e.demographic_id=d.demographic_id
WHERE d.race_ethnicity IS NOT NULL AND e.d30 IN (0,1)
GROUP BY d.race_ethnicity HAVING COUNT(*) >= 10 ORDER BY Mortality_Rate DESC;
-- Q2.1: survival by ALS status (unadjusted)
SELECT CASE WHEN e.als=1 THEN 'ALS' ELSE 'Non-ALS' END AS ALS_Group,
 COUNT(*) AS Total_Patients, SUM(CASE WHEN e.d30=0 THEN 1 ELSE 0 END) AS Total_Survivors,
 ROUND(AVG(CASE WHEN e.d30=0 THEN 1.0 ELSE 0.0 END)*100,2) AS Survival_Rate
FROM EMS_Encounter e INNER JOIN Transport t ON e.transport_id=t.transport_id
WHERE e.als IN (0,1) AND e.d30 IN (0,1)
GROUP BY e.als HAVING COUNT(*) >= 10 ORDER BY Survival_Rate DESC;
-- Q3.1: mortality by systolic blood pressure indicator
SELECT CASE WHEN p.sbp90=1 THEN 'SBP Below 90' ELSE 'SBP 90 or Above' END AS Blood_Pressure_Group,
 COUNT(*) AS Total_Patients, SUM(e.d30) AS Total_Deaths, ROUND(AVG(e.d30)*100,2) AS Mortality_Rate
FROM EMS_Encounter e INNER JOIN Physiology p ON e.physiology_id=p.physiology_id
WHERE p.sbp90 IN (0,1) AND e.d30 IN (0,1)
GROUP BY p.sbp90 HAVING COUNT(*) >= 10 ORDER BY Mortality_Rate DESC;
