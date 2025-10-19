-- Identify the most common pizza size ordered.

SELECT 
    pizzas.size, SUM(order_details.quantity) AS orders_count
FROM
    order_details
        JOIN
    pizzas ON order_details.pizza_id = pizzas.pizza_id
GROUP BY pizzas.size
ORDER BY orders_count DESC
LIMIT 1;