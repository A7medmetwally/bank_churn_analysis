select *
from bankchurners;

select count(*)
from bankchurners;

set sql_safe_updates =0;

select replace(gender,'M','Male')
from bankchurners;
update bankchurners
set gender=replace(gender,'M','Male');

select replace(gender,'Femaleemaleemal','Femal')
from bankchurners;
update bankchurners
set gender=replace(gender,'Femaleemaleemal','Female');

select Attrition_Flag,count(Attrition_Flag)
from bankchurners
group by Attrition_Flag;

SELECT Attrition_Flag,count(*) *100.0/(select
count(*) from bankchurners) as percentage
from bankchurners
group by Attrition_Flag
having Attrition_Flag= 'Attrited Customer';

select gender,avg(customer_age)as Avg_age,avg(Credit_Limit) as Credit_Limit
from bankchurners
group by Gender;

select 	CLIENTNUM,sum(Total_Trans_Amt) as total
from bankchurners
group by CLIENTNUM
order by total desc
limit 10;

select *
from bankchurners
where Education_Level='Unknown' or Income_Category='Unknown';

select card_category,round(count(*)*100.0 /(select count(*)
from bankchurners),2
)
from bankchurners
group by Card_Category;

select Income_Category,round(count(*)*100.0 /(select count(*)
from bankchurners),2
)as percentage
from bankchurners
group by Income_Category
order by percentage desc;
 
select attrition_flag,avg(Total_Trans_Ct)
from bankchurners
group by Attrition_Flag;

select 
case
when customer_age <'30'then '1.under 30'
when customer_age between 30 and 40 then '2. 30-40'
when customer_age between 40 and 50 then '3. 40-50'
when customer_age between 50 and 60 then '4. 50-60'
when customer_age >60 then '5. 60+'
end as age,
count(*) customers,
 ROUND(100.0 * SUM(Attrition_Flag = 'Attrited Customer') / COUNT(*), 2) AS churn_rate_pct
from bankchurners
group by age
order by age asc;

select Months_Inactive_12_mon,round(sum(Attrition_Flag = 'Attrited Customer')*100.0/ count(*),2)
from bankchurners
group by Months_Inactive_12_mon
order by Months_Inactive_12_mon ;

select Contacts_Count_12_mon,count(*) count,round(sum(Attrition_Flag= 'Attrited Customer')*100.0/ count(*),2) percentage
from bankchurners
group by Contacts_Count_12_mon
having Contacts_Count_12_mon>=4;

select Income_Category,Card_Category,count(*) as count,round(sum(Attrition_Flag= 'Attrited Customer')*100.0/ count(*),2) percentage
from bankchurners
group by Income_Category,Card_Category
 HAVING COUNT(*) >= 30
   AND 100.0 * SUM(Attrition_Flag = 'Attrited Customer') / COUNT(*) >
       (SELECT 100.0 * AVG(Attrition_Flag = 'Attrited Customer') FROM bankchurners)
ORDER BY Income_Category DESC;

select
case
when Avg_Utilization_Ratio=0 then  'zero'
when Avg_Utilization_Ratio <0.3 then  'low'
when Avg_Utilization_Ratio <0.6 then  'medium'
else 'High'
end as categroy,
count(*)as count,
round(sum(Attrition_Flag = 'Attrited Customer')*100.0/count(*),2 )as percentage
from bankchurners
group by Avg_Utilization_Ratio;

WITH ranked AS (
  SELECT CLIENTNUM,
         Card_Category,
         Total_Trans_Amt,
         RANK() OVER (
           PARTITION BY Card_Category
           ORDER BY Total_Trans_Amt DESC
         ) AS rnk
  FROM bankchurners
)
SELECT Card_Category, rnk, CLIENTNUM, Total_Trans_Amt
FROM ranked
WHERE rnk <= 3
ORDER BY Card_Category, rnk;



