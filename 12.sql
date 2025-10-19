-- Analyze the cumulative revenue generated over time.

select Order_date,sum(Revenue) over (order by order_date) as Cum_revenue from
(select orders.order_date, SUM(order_details.quantity * pizzas.price) AS Revenue
from order_details join pizzas
on order_details.pizza_id = pizzas.pizza_id
join orders on orders.order_id = order_details.order_id
group by order_date) AS sales;