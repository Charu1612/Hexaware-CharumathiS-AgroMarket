SELECT
    s.subscriber_id,
    s.subscriber_name,
    u.data_used_gb
FROM subscribers s
LEFT JOIN usage_records u
ON s.subscriber_id = u.subscriber_id;

SELECT
    s.subscriber_id,
    s.subscriber_name,
    SUM(u.data_used_gb) AS total_data_used,
    AVG(u.data_used_gb) AS average_data_used
FROM subscribers s
LEFT JOIN usage_records u
ON s.subscriber_id = u.subscriber_id
GROUP BY s.subscriber_id, s.subscriber_name;

SELECT
    s.subscriber_id,
    s.subscriber_name,
    COALESCE(SUM(u.data_used_gb), 0) AS total_data_used,
    COALESCE(AVG(u.data_used_gb), 0) AS average_data_used
FROM subscribers s
LEFT JOIN usage_records u
ON s.subscriber_id = u.subscriber_id
GROUP BY s.subscriber_id, s.subscriber_name;





