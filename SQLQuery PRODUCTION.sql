select* from Manufacturing_Line_Productivity
SELECT * FROM [Line Products]
SELECT * FROM Downtime_Factors
SELECT * FROM Downtime

#Data_Structure

SELECT COUNT(*) Batch_Rows FROM Manufacturing_Line_Productivity
SELECT COUNT(*) Product_Rows FROM [Line Products]
SELECT COUNT(*) Factor_Rows FROM Downtime_Factors
SELECT COUNT(*) Downtime_Rows FROM Downtime

select  * from Manufacturing_Line_Productivity
WHERE Batch IS NULL;
SELECT * FROM [Line Products] WHERE Product IS NULL;
SELECT * FROM Downtime_Factors WHERE Factor IS NULL;
SELECT * FROM Downtime WHERE Batch IS NULL;

SELECT
    Product,
    COUNT(*) AS DuplicateCount
FROM [Line Products]
GROUP BY Product
HAVING COUNT(*) > 1
SELECT
    Factor,
    COUNT(*) AS DuplicateCount
FROM Downtime_Factors
GROUP BY Factor
HAVING COUNT(*) > 1

SELECT
   *,
    COUNT(*) AS DuplicateCount
FROM Downtime
GROUP BY Batch ,Factor, DowntimeValue
HAVING COUNT(*) > 1

SELECT b.Batch
FROM  Manufacturing_Line_Productivity b
LEFT JOIN [Line Products] p
    ON b.Product = p.Product

SELECT
    b.Date,
    b.Product,
    b.Batch,
    b.Operator,
    b.Start_Time,
    b.End_Time,
    DATEDIFF(
        MINUTE,
        CAST(b.Start_Time AS TIME),
        CASE
            WHEN CAST(b.End_Time AS TIME) <
                 CAST(b.Start_Time AS TIME)
            THEN DATEADD(DAY,1,CAST(b.End_Time AS DATETIME))
            ELSE CAST(b.End_Time AS DATETIME)
        END
    ) AS ActualProductionTime,
    p.Min_batch_time,
   DATEDIFF(
        MINUTE,
        CAST(b.Start_Time AS TIME),
        CASE
            WHEN CAST(b.End_Time AS TIME) <
                 CAST(b.Start_Time AS TIME)
            THEN DATEADD(DAY,1,CAST(b.End_Time AS DATETIME))
            ELSE CAST(b.End_Time AS DATETIME)
        END
    ) - p.Min_batch_time AS ExcessProductionTime
INTO Production_Efficiency_Analysis
FROM Manufacturing_Line_Productivity b
INNER JOIN [Line Products] p
    ON b.Product = p.Product

select TOP 10 Date,Batch ,Product, ExcessProductionTime 
from  Production_Efficiency_Analysis
ORDER BY ExcessProductionTime DESC

SELECT Product,
AVG(ExcessProductionTime ) Avg_EPT
from Production_Efficiency_Analysis
group by Product
order by 2

select sum(Min_batch_time) *100 / sum(ActualProductionTime) 
Overall_production_efficiency_pct
from Production_Efficiency_Analysis


select Product, sum(Min_batch_time) *100 / sum(ActualProductionTime) 
Production_efficiency_pct
from Production_Efficiency_Analysis
group by Product
Order by 2

select Operator, sum(Min_batch_time) *100 / sum(ActualProductionTime) 
Production_efficiency_pct
from Production_Efficiency_Analysis
group by Operator
order by 2

select *  from Downtime
select *  from Production_Efficiency_Analysis

select 
d.batch,
d.factor,
d.DowntimeValue,
p.Product,
p.Operator,
p.ActualProductionTime,
p.ExcessProductionTime
INTO DowntimeAnalysis
from Downtime d
LEFT JOIN Production_Efficiency_Analysis p
ON d.Batch=p.Batch

select * from DowntimeAnalysis

select sum(DowntimeValue)  Total_Downtime_min from DowntimeAnalysis

select Factor, count(Factor) Frequency 
from DowntimeAnalysis
group by Factor
order by  count(Factor) Desc

select Factor, sum(DowntimeValue) Downtime
from DowntimeAnalysis
group by Factor
order by sum(DowntimeValue)Desc

select Factor, sum(DowntimeValue) *100 /(select sum(DowntimeValue)  Total_Downtime_min from DowntimeAnalysis) Downtime_Pct
from DowntimeAnalysis
group by Factor
order by 2

select Product, sum(DowntimeValue) Downtime
from DowntimeAnalysis
group by Product
order by sum(DowntimeValue)Desc

select Operator, sum(DowntimeValue) Downtime
from DowntimeAnalysis
group by Operator
order by sum(DowntimeValue)Desc

select *  from Production_Efficiency_Analysis

select count(distinct Batch) Batches
from Production_Efficiency_Analysis

select avg (ActualProductionTime) Avg_ProductionTime
from Production_Efficiency_Analysis


select avg (ExcessProductionTime) Avg_ExcessProductionTime
from Production_Efficiency_Analysis

select Operator,
count(distinct Batch) Batches
from Production_Efficiency_Analysis
group by Operator
Order by 2

select Operator,
avg (ActualProductionTime) Avg_ProductionTime
from Production_Efficiency_Analysis
group by Operator
Order by 2

select Operator,
avg (ExcessProductionTime) Avg_ExcessProductionTime
from Production_Efficiency_Analysis
group by Operator
Order by 2

select * from Downtime_Factors

select 
p.Operator,
sum(d.DowntimeValue) Downtime
from Downtime d
INNER JOIN Production_Efficiency_Analysis P
ON d.Batch=p.Batch
LEFT JOIN Downtime_Factors f
ON d.Factor=f.Factor
where Operator_Error ='Yes'
Group by Operator

select 
p.Operator,
sum(d.DowntimeValue) Downtime
from Downtime d
INNER JOIN Production_Efficiency_Analysis P
ON d.Batch=p.Batch
LEFT JOIN Downtime_Factors f
ON d.Factor=f.Factor
where Operator_Error ='No'
Group by Operator

select 
p.Operator,
count(distinct f.Factor) Factor,
f.Description
from Downtime d
INNER JOIN Production_Efficiency_Analysis P
ON d.Batch=p.Batch
LEFT JOIN Downtime_Factors f
ON d.Factor=f.Factor
where Operator_Error ='Yes'
Group by Operator, Description

select 
f.Description,
count(f.Description) Factor
from Downtime d
INNER JOIN Production_Efficiency_Analysis P
ON d.Batch=p.Batch
LEFT JOIN Downtime_Factors f
ON d.Factor=f.Factor
where Operator_Error ='Yes'
Group by Description
order by 2

select 
Product, count(distinct Batch) Batch
from Production_Efficiency_Analysis 
group by Product 
Order by 2


select 
Product,Sum (ActualProductionTime) ActualProductionTime
from Production_Efficiency_Analysis 
group by Product 
Order by 2

Select * FROM [Line Products]

select 
p.product,
count(distinct f.Factor) Factor,
f.Description
from Downtime d
INNER JOIN Production_Efficiency_Analysis P
ON d.Batch=p.Batch
LEFT JOIN Downtime_Factors f
ON d.Factor=f.Factor
Group by Product, Description


select 
f.Description,
count(distinct p.product) Product
from Downtime d
INNER JOIN Production_Efficiency_Analysis P
ON d.Batch=p.Batch
LEFT JOIN Downtime_Factors f
ON d.Factor=f.Factor
Group by Description
order by 2
