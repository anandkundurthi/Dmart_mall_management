USE dmart_mall_management;

SELECT P.product_name,
I.quantity AS stock_quantity
FROM products P
JOIN inventory I ON P.product_id = I.product_id
WHERE I.quantity < 40;



SELECT
SUM(SI.price) AS total_sales
FROM sales_items SI
JOIN sales S ON SI.sale_id = S.sale_id
GROUP BY S.sale_date;


SELECT P.product_name,
SUM(quantity) AS total_quantity
FROM products P 
JOIN sales_items S ON P.product_id = S.product_id
GROUP BY P.product_name
ORDER BY total_quantity DESC;


SELECT P.product_name
FROM products P
JOIN sales_items S ON P.product_id = S.product_id
WHERE S.quantity = 0 or S.quantity = 1;


SELECT C.customer_name,
SUM(total_amount) AS total_spending
FROM customers C
JOIN sales S ON  C.customer_id = S.customer_id
GROUP BY C.customer_name
ORDER BY total_spending DESC;




SELECT C.customer_name
FROM customers C 
JOIN sales S ON C.customer_id = S.customer_id
WHERE S.total_amount >
(
    SELECT
    AVG(S.total_amount) AS average_customer_spending
    FROM Sales S
    JOIN customers C ON S.customer_id = C.customer_id
);


SELECT
SUM(S.price) AS total_revenue
FROM sales_items S
JOIN products P ON S.product_id = P.product_id
GROUP BY P.category_id;


SELECT 
    p.product_name,
    SUM(si.quantity) AS total_sold,
    i.quantity AS current_stock
FROM sales_items si
JOIN products p 
    ON si.product_id = p.product_id
JOIN inventory i 
    ON p.product_id = i.product_id
GROUP BY p.product_name, i.quantity
HAVING 
    SUM(si.quantity) > 5
    AND i.quantity < 50;


SELECT
sale_date,
SUM(total_amount) AS highest_total_sales
FROM sales
GROUP BY sale_date
ORDER BY highest_total_sales DESC
LIMIT 1;


SELECT
    C.customer_name
FROM customers C 
JOIN sales S ON C.customer_id = S.customer_id
WHERE S.sale_id > 1;


SELECT
    P.product_name,
    I.quantity AS stock_available
FROM products P
JOIN inventory I ON P.product_id = I.product_id
LEFT JOIN sales_items si ON P.product_id = si.product_id
WHERE si.product_id IS NULL;


SELECT 
COUNT(S.sale_id) AS no_of_orders,
SUM(SI.price) AS total_amount_spent
FROM sales S 
JOIN sales_items SI ON S.sale_id = SI.sale_id
GROUP BY S.customer_id;


SELECT P.product_name
FROM products P
JOIN(
    SELECT product_id,
        AVG(quantity) AS quantity_per_product
    FROM sales_items
    GROUP BY product_id
)avg_sales
ON P.product_id = avg_sales.product_id
WHERE avg_sales.quantity_per_product <(
    SELECT AVG(quantity) FROM sales_items
);



SELECT SI.product_id
FROM sales_items SI
JOIN sales S ON SI.sale_id = S.sale_id
WHERE quantity IS NULL
GROUP BY SI.product_id;


SELECT 
    p.product_name,
    SUM(si.quantity * si.price) AS product_revenue,
    ROUND(
        (SUM(si.quantity * si.price) /
         (SELECT SUM(quantity * price) FROM sales_items)
        ) * 100, 
    2) AS revenue_percentage
FROM sales_items si
JOIN products p 
    ON si.product_id = p.product_id
GROUP BY p.product_name
ORDER BY revenue_percentage DESC;




SELECT C.category_name,
SUM(si.price) AS total_revenue
FROM sales_items si
JOIN products P ON si.product_id = P.product_id
JOIN categories C ON P.category_id = C.category_id
GROUP BY C.category_name
ORDER BY total_revenue DESC;



SELECT P.product_name,
    i.quantity AS stock_quantity,
    P.price,
    (P.price * i.quantity) AS total_inventory_value
FROM inventory i 
JOIN products P ON i.product_id = P.product_id
ORDER BY total_inventory_value DESC;


SELECT C.customer_name
FROM customers C
JOIN sales S ON C.customer_id = S.customer_id
JOIN sales_items si ON S.sale_id = si.sale_id
WHERE si.quantity = 1;



SELECT P.product_name
FROM products P
JOIN inventory I ON P.product_id = I.product_id
WHERE quantity <
(   SELECT
        SUM(quantity) AS total_quantity
    FROM sales_items
);