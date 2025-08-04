-- CREATE TABLE
CREATE TABLE saas_usage (
    user_id VARCHAR(10) PRIMARY KEY,
    signup_date DATE,
    last_login DATE,
    subscription_type ENUM('Free', 'Basic', 'Pro', 'Enterprise'),
    monthly_usage_hours DECIMAL(6,2),
    active_days_per_month INT,
    churn_flag ENUM('Yes', 'No'),
    customer_segment ENUM('Small Business', 'Mid-Market', 'Enterprise'),
    region ENUM('North America', 'Europe', 'Asia', 'Other')
);

SELECT *
FROM saas_usage;

-- KPIs Overview
SELECT 
	COUNT(*) AS Total_users,
    SUM(churn_flag = 'Yes') AS Churned_users,
    ROUND(100.0 * SUM(churn_flag = 'Yes') / COUNT(*), 2) AS Churn_rate_pct
FROM saas_usage;

-- Average usage hours & active days
SELECT 
    ROUND(AVG(monthly_usage_hours), 2) AS Avg_usage_hours,
    ROUND(AVG(active_days_per_month), 2) AS Avg_active_days
FROM saas_usage;

-- Monthly Signups (Time based trends)
SELECT 
    DATE_FORMAT(signup_date, '%Y-%m-%d') AS Signup_month,
    COUNT(*) AS User_count
FROM saas_usage
GROUP BY signup_month
ORDER BY signup_month;

-- Monthly churn count
SELECT 
    DATE_FORMAT(signup_date, '%Y-%m-%d') AS Month,
    COUNT(CASE WHEN churn_flag = 'Yes' THEN 1 END) AS Churned_users
FROM saas_usage
GROUP BY month
ORDER BY month;

-- Churn rate by subscription type
SELECT subscription_type,
    COUNT(*) AS Total_users,
    SUM(churn_flag = 'Yes') AS Churned,
    ROUND(100.0 * SUM(churn_flag = 'Yes') / COUNT(*), 2) AS Churn_rate_pct
FROM saas_usage
GROUP BY subscription_type;

-- Churn rate by region
SELECT region,
    COUNT(*) AS Total_users,
    SUM(churn_flag = 'Yes') AS Churned,
    ROUND(100.0 * SUM(churn_flag = 'Yes') / COUNT(*), 2) AS Churn_rate_pct
FROM saas_usage
GROUP BY region;

-- Churn by customer segment
SELECT customer_segment,
    COUNT(*) AS total_users,
    SUM(churn_flag = 'Yes') AS Churned,
    ROUND(100.0 * SUM(churn_flag = 'Yes') / COUNT(*), 2) AS Churn_rate_pct
FROM saas_usage
GROUP BY customer_segment;

-- Average usage by subscription type
SELECT subscription_type,
    ROUND(AVG(monthly_usage_hours), 2) AS Avg_usage,
	ROUND(AVG(active_days_per_month), 2) AS Avg_active_days
FROM saas_usage
GROUP BY subscription_type;

-- Heavy vs Moderate vs Light Users
SELECT 
    CASE 
        WHEN monthly_usage_hours >= 150 THEN 'Heavy'
        WHEN monthly_usage_hours BETWEEN 50 AND 149 THEN 'Moderate'
        ELSE 'Light'
    END AS user_type,
    COUNT(*) AS user_count
FROM saas_usage
GROUP BY user_type;

-- User distribution by region
SELECT region,
    COUNT(*) AS User_count
FROM saas_usage
GROUP BY region;

-- User distribution by customer segment
SELECT customer_segment,
    COUNT(*) AS User_count
FROM saas_usage
GROUP BY customer_segment;

-- Retention days per user
SELECT user_id,
    DATEDIFF(last_login, signup_date) AS Retention_days
FROM saas_usage;

-- Average retention by subscription type
SELECT subscription_type,
    ROUND(AVG(DATEDIFF(last_login, signup_date)), 2) AS Avg_retention_days
FROM saas_usage
GROUP BY subscription_type;

-- Top 10 most active users
SELECT user_id, monthly_usage_hours AS Active_users
FROM saas_usage
ORDER BY monthly_usage_hours DESC
LIMIT 10;

-- Bottom 10 users by activity
SELECT user_id, monthly_usage_hours AS Least_users
FROM saas_usage
ORDER BY monthly_usage_hours ASC
LIMIT 10;
