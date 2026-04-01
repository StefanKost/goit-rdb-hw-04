USE lab3_homework;

SELECT
    od.id                                  AS order_detail_id,
    o.id                                   AS order_id,
    o.date                                 AS order_date,
    c.name                                 AS customer_name,
    sh.name                                AS shipper_name,
    sup.name                               AS supplier_name,
    e.employee_id,
    CONCAT(e.first_name, ' ', e.last_name) AS employee_name,
    p.name                                 AS product_name,
    cat.name                               AS category_name,
    od.quantity
FROM order_details od
INNER JOIN orders     o   ON od.order_id   = o.id
INNER JOIN customers  c   ON o.customer_id = c.id
INNER JOIN employees  e   ON o.employee_id = e.employee_id
INNER JOIN products   p   ON od.product_id = p.id
INNER JOIN categories cat ON p.category_id = cat.id
INNER JOIN shippers   sh  ON o.shipper_id  = sh.id
INNER JOIN suppliers  sup ON p.supplier_id = sup.id
WHERE e.employee_id > 3 AND e.employee_id <= 10;