Use database
USE FraudAnalysis;
GO

-- 1. High-frequency review activity
SELECT
    user_id,
    COUNT(*) AS reviews_on_day
FROM reviews
WHERE review_date >= '2024-01-01'
  AND review_date < '2024-01-02'
GROUP BY user_id
HAVING COUNT(*) > 5;
GO

-- 2. Users with unusually high total activity
SELECT
    user_id,
    COUNT(*) AS total_reviews
FROM reviews
GROUP BY user_id
HAVING COUNT(*) > 5;
GO

-- 3. Shared IP address detection
SELECT
    ip_address,
    COUNT(DISTINCT user_id) AS users_count,
    COUNT(*) AS total_reviews
FROM reviews
GROUP BY ip_address
HAVING COUNT(DISTINCT user_id) > 2;
GO

-- 4. Extreme rating behavior
SELECT
    user_id,
    AVG(rating * 1.0) AS avg_rating,
    COUNT(*) AS total_reviews
FROM reviews
GROUP BY user_id
HAVING AVG(rating * 1.0) >= 4.8 OR AVG(rating * 1.0) <= 1.2;
GO

-- 5. New accounts with high activity shortly after signup
SELECT
    user_id,
    COUNT(*) AS early_reviews
FROM reviews
WHERE review_date <= DATEADD(DAY, 2, account_created)
GROUP BY user_id
HAVING COUNT(*) > 3;
GO