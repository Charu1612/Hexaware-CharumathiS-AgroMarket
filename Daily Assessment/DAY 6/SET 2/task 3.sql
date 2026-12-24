SELECT *
FROM policies
WHERE status = 'Active';

SELECT
    customer_id,
    COUNT(policy_id) AS total_policies
FROM policies
WHERE status = 'Active'
GROUP BY customer_id
HAVING COUNT(policy_id) > 1;

