#通过最近购买时间(R)、频率(F)、金额(M)将用户分层。
WITH rfm_raw AS(
    SELECT u.user_id,
    DATEDIFF(NOW(), MAX(b.action_time)) AS R_score,
    COUNT(b.user_id) AS F_score,
    SUM(p.price) AS M_score

    FROM user_behavior b
    JOIN users u ON b.user_id = u.user_id
    JOIN products p ON b.product_id = p.product_id
    WHERE b.behavior_type = 'buy'
    GROUP BY u.user_id
),
rfm_label AS(
    SELECT user_id,
    CASE WHEN R_score < (SELECT AVG(R_score) FROM rfm_raw) THEN '高' ELSE '低' END as R_label,
    CASE WHEN F_score > (SELECT AVG(F_score) FROM rfm_raw) THEN '高' ELSE '低' END as F_label,
    CASE WHEN M_score > (SELECT AVG(M_score) FROM rfm_raw) THEN '高' ELSE '低' END as M_label
    FROM rfm_raw
)

SELECT user_id,
       CASE
            WHEN R_label='高' AND F_label='高' AND M_label='高' THEN '重要价值客户'
            WHEN R_label='高' AND F_label='低' AND M_label='高' THEN '重要发展客户'
            WHEN R_label='低' AND F_label='高' AND M_label='高' THEN '重要保持客户'
            WHEN R_label='低' AND F_label='低' AND M_label='高' THEN '重要挽留客户'
            ELSE '一般客户'
        END as user_category    
FROM rfm_label;
