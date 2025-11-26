SELECT 
    p.product_id,
    p.category_name,
    COUNT(*) as sales_volume,
    SUM(p.price) as total_revenue
FROM user_behavior b
JOIN products p ON b.product_id = p.product_id
WHERE b.behavior_type = 'buy'
GROUP BY p.product_id, p.category_name
ORDER BY sales_volume DESC
LIMIT 10;