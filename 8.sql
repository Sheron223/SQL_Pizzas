-- Join relevant tables to find the category-wise distribution of pizzas.

SELECT 
    Category, COUNT(name) AS Count
FROM
    pizza_types
GROUP BY category