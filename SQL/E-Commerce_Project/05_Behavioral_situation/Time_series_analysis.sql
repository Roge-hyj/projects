SELECT 
    action_hour,
    COUNT(*) as total_actions,
    COUNT(DISTINCT user_id) as uv
FROM user_behavior
WHERE behavior_type = 'pv' -- 只看浏览量
GROUP BY action_hour
ORDER BY action_hour;