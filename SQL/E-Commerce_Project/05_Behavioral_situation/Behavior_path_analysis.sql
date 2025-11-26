-- 统计各环节人数
SELECT 
    COUNT(DISTINCT CASE WHEN behavior_type = 'pv' THEN user_id END) as pv_users,
    COUNT(DISTINCT CASE WHEN behavior_type = 'cart' THEN user_id END) as cart_users,
    COUNT(DISTINCT CASE WHEN behavior_type = 'buy' THEN user_id END) as buy_users,
    -- 计算总转化率
    COUNT(DISTINCT CASE WHEN behavior_type = 'buy' THEN user_id END) / 
    COUNT(DISTINCT CASE WHEN behavior_type = 'pv' THEN user_id END) as total_conversion_rate
FROM user_behavior;