-- Group the orders by date and calculate the average number of pizzas ordered per day.

SELECT 
    round(AVG(quantity),0) AS Average_pizzas
FROM
    (SELECT 
        DATE(orders.order_date) AS Date,
            SUM(order_details.quantity) AS quantity
    FROM
        orders
    JOIN order_details ON orders.order_id = order_details.order_id
    GROUP BY Date) AS order_quantity;
