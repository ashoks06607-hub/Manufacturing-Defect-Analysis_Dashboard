CREATE DATABASE manufacturing_quality;
USE manufacturing_quality;

CREATE TABLE manufacturing_data(
    RecordID INT AUTO_INCREMENT PRIMARY KEY,

    ProductionVolume INT,
    ProductionCost DECIMAL(10,2),
    SupplierQuality DECIMAL(5,2),
    DeliveryDelay INT,
    DefectRate DECIMAL(5,2),
    QualityScore DECIMAL(5,2),
    MaintenanceHours INT,
    DowntimePercentage DECIMAL(5,2),
    InventoryTurnover DECIMAL(5,2),
    StockoutRate DECIMAL(5,4),
    WorkerProductivity DECIMAL(5,2),
    SafetyIncidents INT,
    EnergyConsumption DECIMAL(10,2),
    EnergyEfficiency DECIMAL(5,3),
    AdditiveProcessTime DECIMAL(5,2),
    AdditiveMaterialCost DECIMAL(10,2),
    DefectStatus INT
);

desc manufacturing_data;
SELECT *
FROM manufacturing_defect_dataset
LIMIT 10;

SELECT DATABASE();
use manufacturing_quality;

select *
from manufacturing_defect_dataset
limit 10;


ALTER TABLE manufacturing_defect_dataset
ADD COLUMN RecordID INT AUTO_INCREMENT PRIMARY KEY FIRST; #This adds RecordID as the first column and MySQL automatically assigns Primary keys


select*
from manufacturing_defect_dataset
limit 10;

-- Overall Defect Percentage --
SELECT COUNT(*) AS Total_Production_Records, SUM(DefectStatus) AS Defective_Records,
ROUND(SUM(DefectStatus) * 100.0 / COUNT(*),2) AS Defect_Percentage
FROM manufacturing_defect_dataset;
-- Approximately one out of every four production records is defective. 
-- This establishes the plant's current quality baseline and highlights the opportunity for operational improvements.
-- **DefectStatus is encoded as a binary variable (0 = non-defective, 1 = defective). Summing the column directly returns the total number of defective records without needing a CASE statement.**

-- How do operational metrics differ between defective and non-defective production?
SELECT DefectStatus, count(*) as Total_Records, ROUND(AVG(QualityScore),2) AS Avg_QualityScore,
ROUND(AVG(SupplierQuality),2) AS Avg_SupplierQuality,
ROUND(AVG(WorkerProductivity),2) AS Avg_WorkerProductivity,
ROUND(AVG(DowntimePercentage),2) AS Avg_Downtime,
ROUND(AVG(MaintenanceHours),2) AS Avg_MaintenanceHours
FROM manufacturing_defect_dataset
GROUP BY DefectStatus;

-- From the Observations from above output, we can see that Defective production records are associated with higher maintenance hours.
-- Also Production records labeled as defective have quality scores approximately 6.3 points lower than non-defective records (85.44 - 79.13 = 6.31).
-- Supplier quality doesn't appear to be a major differentiator in this dataset.
-- Worker productivity does not seems to be playing a vital role either
-- Downtime is alomst identical, no difference recorded.


-- Which factors are associated with the highest defect rate? --
SELECT RecordID, QualityScore, MaintenanceHours, DowntimePercentage, SupplierQuality, WorkerProductivity, DefectRate
FROM manufacturing_defect_dataset
WHERE DefectStatus = 1
ORDER BY DefectRate DESC
LIMIT 10;


-- Categorize quality performance --
SELECT CASE
WHEN QualityScore >= 90 THEN 'Excellent'
WHEN QualityScore >= 80 THEN 'Good'
WHEN QualityScore >= 70 THEN 'Average'
ELSE 'Poor'
END AS Quality_Category, COUNT(*) AS Total_Records, ROUND(AVG(DefectRate),2) AS Avg_DefectRate
FROM manufacturing_defect_dataset
GROUP BY Quality_Category
ORDER BY Avg_DefectRate DESC;

-- Ranking the records --
SELECT RecordID, DefectRate,
RANK() OVER (ORDER BY DefectRate DESC) AS Defect_Rank
FROM manufacturing_defect_dataset
LIMIT 10;


-- Find records with above-average defect rate --
SELECT RecordID, DefectRate, QualityScore
FROM manufacturing_defect_dataset
WHERE DefectRate >(SELECT AVG(DefectRate) FROM manufacturing_defect_dataset);