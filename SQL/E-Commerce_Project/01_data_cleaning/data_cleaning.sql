ALTER TABLE user_behavior ADD COLUMN id INT AUTO_INCREMENT PRIMARY KEY;
DELETE t1
FROM user_behavior t1
JOIN (
    SELECT id,
    # ROW_NUMBER()意思是“报数”。在每一组内部，给数据排序号
    #PARTITION BY ...：意思是“分组”。这里把 user_id, product_id, behavior_type , action_time 这四个字段都完全一样的数据视为“一组”。
        ROW_NUMBER() OVER (PARTITION BY user_id, product_id, behavior_type, action_time ORDER BY id) AS rn
    FROM user_behavior
)t2 ON t1.id = t2.id
WHERE t2.rn > 1;
ALTER TABLE user_behavior DROP COLUMN id;

ALTER TABLE user_behavior ADD COLUMN action_date DATE;
ALTER TABLE user_behavior ADD COLUMN action_hour INT;

UPDATE user_behavior 
SET action_date = DATE(action_time), 
    action_hour = HOUR(action_time);
