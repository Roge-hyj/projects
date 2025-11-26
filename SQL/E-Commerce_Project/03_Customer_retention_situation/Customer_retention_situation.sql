SELECT
    a.action_date as first_data,
    COUNT(DISTINCT a.user_id) AS active_users,
    COUNT(DISTINCT b.user_id) AS retained_users,
    #CONCAT 是 MySQL 中用于将多个字符串连接成一个字符串的函数。如果任意一个参数为 NULL，则返回结果也为 NULL。
    CONCAT(ROUND(COUNT(DISTINCT b.user_id) / COUNT(DISTINCT a.user_id) * 100, 2), '%') AS retention_rate
FROM user_behavior a
LEFT JOIN user_behavior b
    ON a.user_id = b.user_id
    AND DATEDIFF(b.action_time, a.action_time)=1-- 相差1天
    GROUP BY a.action_date;