SELECT 
    p.category_name,
    SUM(CASE WHEN b.behavior_type = 'pv' THEN 1 ELSE 0 END) AS view_count,
    SUM(CASE WHEN b.behavior_type = 'buy' THEN 1 ELSE 0 END) AS buy_count,
    
    -- 购买/浏览 转化率
    CONCAT(ROUND(
        SUM(CASE WHEN b.behavior_type = 'buy' THEN 1 ELSE 0 END) / 
        NULLIF(SUM(CASE WHEN b.behavior_type = 'pv' THEN 1 ELSE 0 END), 0) * 100
    , 2), '%') AS conversion_rate
FROM user_behavior b
JOIN products p ON b.product_id = p.product_id
GROUP BY p.category_name
ORDER BY conversion_rate DESC;