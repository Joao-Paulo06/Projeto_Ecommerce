

SET search_path = ecommerce;


SELECT c.client_id, p.full_name, COUNT(o.order_id) AS pedidos
FROM client c
LEFT JOIN person p ON p.person_id = c.person_id
LEFT JOIN "order" o ON o.client_id = c.client_id
GROUP BY c.client_id, p.full_name
ORDER BY pedidos DESC;


SELECT v.vendor_id, s.supplier_id, per.full_name
FROM vendor v
JOIN supplier s ON s.person_id = v.person_id
JOIN person per ON per.person_id = v.person_id;


SELECT pr.product_id, pr.sku, pr.name,
       s.company_name,
       ps.cost,
       COALESCE(inv.quantity,0) AS stock
FROM product pr
LEFT JOIN product_supplier ps ON ps.product_id = pr.product_id
LEFT JOIN supplier s ON s.supplier_id = ps.supplier_id
LEFT JOIN inventory inv ON inv.product_id = pr.product_id
ORDER BY pr.product_id;


SELECT s.company_name, array_agg(pr.name) AS produtos
FROM supplier s
JOIN product_supplier ps ON ps.supplier_id = s.supplier_id
JOIN product pr ON pr.product_id = ps.product_id
GROUP BY s.company_name;


SELECT o.order_id, p.full_name AS cliente, o.order_date,
       SUM(oi.unit_price * oi.quantity) AS total_value,
       CASE WHEN SUM(oi.unit_price * oi.quantity) >= 200 THEN 'high' ELSE 'normal' END AS order_class
FROM "order" o
JOIN order_item oi ON oi.order_id = o.order_id
JOIN client c ON c.client_id = o.client_id
JOIN person p ON p.person_id = c.person_id
GROUP BY o.order_id, p.full_name, o.order_date
HAVING SUM(oi.unit_price * oi.quantity) > 100
ORDER BY total_value DESC;


