SELECT
    policy_number,
    expiry_date,
    DATE_ADD(expiry_date, INTERVAL 30 DAY) AS renewal_reminder_date
FROM policies;

SELECT
    policy_number,
    start_date,
    expiry_date,
    DATEDIFF(expiry_date, start_date) AS policy_duration_days
FROM policies;SELECT
    policy_number,
    start_date,
    expiry_date,
    DATEDIFF(expiry_date, start_date) AS policy_duration_days
FROM policies;

SELECT
    c.customer_name,
    TIMESTAMPDIFF(YEAR, c.dob, CURDATE()) AS age,
    CASE
        WHEN TIMESTAMPDIFF(YEAR, c.dob, CURDATE()) < 30 THEN 'Young'
        WHEN TIMESTAMPDIFF(YEAR, c.dob, CURDATE()) BETWEEN 30 AND 50 THEN 'Middle Aged'
        ELSE 'Senior'
    END AS age_band
FROM customers c;

SELECT
    UPPER(c.customer_name) AS customer_name,
    CONCAT('Policy: ', p.policy_number) AS policy_details,
    p.product_name
FROM policies p
JOIN customers c
ON p.customer_id = c.customer_id;

SELECT
    CONCAT(
        'XXXX',
        RIGHT(policy_number, 4)
    ) AS masked_policy_number
FROM policies;

