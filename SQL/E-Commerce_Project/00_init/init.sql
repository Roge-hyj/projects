#users
CREATE TABLE users (
    user_id INT,
    signup_time DATETIME,
    gender VARCHAR(10),
    age INT,
    PRIMARY KEY (user_id)
);

#products
CREATE TABLE products (
    product_id INT,
    category_name VARCHAR(50),
    price DECIMAL(10, 2),
    PRIMARY KEY (product_id)
);

#user_behavior
--包含：点击(pv), 收藏(fav), 加购(cart), 购买(buy)
CREATE TABLE user_behavior (
    user_id INT,
    product_id INT,
    behavior_type VARCHAR(20),
    action_time DATETIME
);