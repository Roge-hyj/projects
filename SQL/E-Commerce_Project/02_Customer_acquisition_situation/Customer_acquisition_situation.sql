#语法：WITH 临时表名 AS ( 具体查询代码 )
WITH daily_new AS(
    SELECT 
        DATE(signup_time) AS dates,
        COUNT(user_id) AS new_users
    FROM 
        users
    GROUP BY 
        DATE(signup_time)
)
#窗口函数 LAG(new_users, 1) OVER(ORDER BY dates)  偷看上一行 new_users 的值   
#
SELECT dates,new_users,
        (new_users - LAG(new_users,1) OVER (ORDER BY dates)) /
        LAG(new_users,1) OVER (ORDER BY dates) AS growth_rate
FROM daily_new