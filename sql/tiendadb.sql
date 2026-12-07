--Las ciudades distintas donde hay clientes, en orden alfabético
SELECT DISTINCT ciudad
FROM clientes
ORDER BY ciudad ASC;

-- Los productos de la categoría `'Electrónica'` que cuestan menos de 500, del más caro al más barato
SELECT nombre, categoria, precio
FROM productos
WHERE categoria LIKE '%electr%' AND precio <= 500       --ILIKE no existe en SQLite, a diferencia de Postgres
ORDER BY precio DESC;

-- Los clientes cuyo nombre empieza con `'J'` y que se registraron en 2024 o después
SELECT id, nombre, fecha_registro
FROM clientes
WHERE nombre LIKE 'J%' AND fecha_registro > '2024-00-00';

-- Escribe una consulta que **creas** que va a fallar o a devolver algo raro, predice qué pasa y ejecútala
SELECT id, nombre, fecha_registro
FROM clientes
WHERE fecha_registro > '20230000';