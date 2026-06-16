select * from customer_churn;


select churn , count(*) from customer_churn 
group by churn;


select  round(count(*)*100.0/(select count(*) from customer_churn),2) as churn_percentage 
from customer_churn
where churn = 'Yes';



select contract , churn , count(*)  from customer_churn
group by contract , churn;



select avg(monthlycharges) , churn from customer_churn
group by churn;



select gender , churn , count(*) from customer_churn
group by gender , churn;


SELECT
    gender,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN churn = 'Yes' THEN 1 ELSE 0 END) AS churned_customers,
    ROUND(
        SUM(CASE WHEN churn = 'Yes' THEN 1 ELSE 0 END) * 100.0
        / COUNT(*),
        2
    ) AS churn_rate
FROM customer_churn
GROUP BY gender;
