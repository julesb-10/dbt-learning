SELECT
    o.order_id,
    c.customer_id,
    c.customer_name,
    p.product_id,
    p.product_name,
    o.quantity,
    o.order_date
FROM customers.orders o
JOIN  --Using ref keyword to select output customers table of the stg_customers model
    {{ref("stg_customers")}} c ON o.customer_id = c.customer_id
JOIN
    customers.products p ON o.product_id = p.product_id