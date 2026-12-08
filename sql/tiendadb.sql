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
WHERE nombre LIKE 'J%' AND fecha_registro > '2024-01-01';

-- Escribe una consulta que **creas** que va a fallar o a devolver algo raro, predice qué pasa y ejecútala
SELECT id, nombre, fecha_registro
FROM clientes
WHERE fecha_registro > '20230000'; --imprime todos los registros de la bd

SELECT typeof(fecha_registro), typeof('20230000') FROM clientes LIMIT 1         --ambos textos son de tipo TEXT

/*
    Las fechas en SQLite se guardan como tipo TEXT ("YYYY-MM-DD HH:MM:SS.SSS"), y como dice la documentación de SQL https://www.sqlite.org/datatype3.html, 4.1, 
    < When two TEXT values are compared an appropriate collating sequence is used to determine the result >
 */