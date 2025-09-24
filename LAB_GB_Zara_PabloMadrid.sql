USE zarabusiness;

-- 1.
SELECT * FROM clientes;

-- 2. 
SELECT * FROM empleados;

-- 3. 
SELECT * FROM tiendas;

-- 4. 
SELECT * FROM prendas;

-- 5. 
SELECT * FROM clientes
WHERE nombre_cliente LIKE 'L%';

-- 6. 
SELECT COUNT(*) AS total_clientes FROM clientes;

-- 7. 
SELECT * FROM compras
WHERE fecha_compra > "2023-05-01";

-- 8. 
UPDATE clientes
SET email_cliente = "nuevo.correo@email.com"
WHERE id_cliente = 1;

-- 9. 
DELETE FROM clientes
WHERE id_cliente = 5;

-- 10. 
SELECT * FROM prendas
WHERE color = "Negro";

-- 11. 
SELECT * FROM tiendas
WHERE ciudad = "Madrid";

-- 12. 
SELECT COUNT(*) AS prendas_mayores_50 FROM prendas
WHERE precio > 50;

-- 13. 
SELECT * FROM empleados
WHERE tienda_id = 1;

-- 14. 
SELECT * FROM clientes
WHERE nombre_cliente LIKE "%Andrés%";

-- 15. 
SELECT * FROM compras
WHERE id_cliente = 2;

-- 16. 
DELETE FROM compras
WHERE monto_total < 30;

-- 17. 
SELECT * FROM prendas
WHERE precio BETWEEN 20 AND 40;

-- 18. 
SELECT * FROM empleados
WHERE nombre_empleado LIKE "%a%";

-- 19. 
SELECT * FROM prendas
ORDER BY precio DESC
LIMIT 5;

-- 20. 
SELECT * FROM compras
WHERE monto_total > 75;

-- 21.
SELECT * FROM prendas
WHERE talla = "M";

-- 22. 
UPDATE prendas
SET talla = "M"
WHERE id_prenda = 3;

-- 23. 
SELECT * FROM empleados
WHERE fecha_contratacion > "2022-01-01";

-- 24. 
SELECT * FROM tiendas
WHERE ciudad = "Barcelona";

-- 25. 
DELETE FROM empleados
WHERE id_empleado = 4;

-- 26. 
SELECT * FROM compras
WHERE fecha_compra < "2023-07-01";

-- 27. 
SELECT * FROM prendas
WHERE tipo_prenda LIKE "%eta";

-- 28. 
SELECT * FROM clientes
WHERE email_cliente NOT LIKE "%hotmail%";

-- 29. 
SELECT COUNT(*) AS compras_sep_2023
FROM compras
WHERE fecha_compra >= "2023-09-01"
  AND fecha_compra <  "2023-10-01";

-- 30. 
UPDATE tiendas
SET direccion = "Nueva Dirección 123"
WHERE id_tienda = 2;

-- 31. 
SELECT * FROM prendas
WHERE tipo_prenda = "Camiseta";

-- 32. 
DELETE FROM prendas
WHERE precio < 20;

-- 33. 
SELECT * FROM tiendas
ORDER BY ciudad ASC;

-- 34. 
SELECT * FROM empleados
WHERE puesto = "Vendedor";

-- 35. 
SELECT COUNT(*) AS prendas_blancas
FROM prendas
WHERE color = "Blanco";

-- 36. 
SELECT * FROM clientes
WHERE CHAR_LENGTH(nombre_cliente) > 10;

-- 37. 
SELECT * FROM compras
WHERE monto_total BETWEEN 50 AND 100;

-- 38. 
SELECT * FROM compras
ORDER BY fecha_compra DESC
LIMIT 3;

-- 39. ??
-- 40. 
SELECT color, COUNT(*) AS total
FROM prendas
GROUP BY color
ORDER BY total_prendas DESC;

-- 41. 
INSERT INTO tiendas (nombre_tienda, direccion, ciudad, pais)
VALUES
("Zara Serrano", "Calle de Serrano, 23", "Madrid", "España"),
("Zara Princesa", "Calle de la Princesa, 40", "Madrid", "España");

-- 42.
UPDATE clientes
SET nombre_cliente = "Micaela Torres",
    email_cliente  = "micaela.torres@email.com"
WHERE nombre_cliente = "Miguel Torres";
