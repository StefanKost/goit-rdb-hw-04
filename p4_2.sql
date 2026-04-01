USE lab3_homework;

SELECT COUNT(*) AS rows_count FROM order_details od
RIGHT JOIN orders     o   ON od.order_id   = o.id
LEFT JOIN customers  c   ON o.customer_id = c.id
RIGHT JOIN employees  e   ON o.employee_id = e.employee_id
RIGHT JOIN products   p   ON od.product_id = p.id
LEFT JOIN categories cat ON p.category_id = cat.id
LEFT JOIN shippers   sh  ON o.shipper_id  = sh.id
RIGHT JOIN suppliers  sup ON p.supplier_id = sup.id;