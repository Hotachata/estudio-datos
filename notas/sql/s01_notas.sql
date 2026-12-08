CREATE DATABASE analysis;

CREATE TABLE teachers (
	id bigserial,												--special integer type that auto-increments every time you add a row to the table
	first_name varchar(25),
	last_name varchar(50),
	school varchar(50),
	hire_date date,
	salary numeric
);

INSERT INTO teachers (first_name, last_name, school, hire_date, salary) VALUES 
('Janet', 'Smith', 'F.D. Roosevelt HS', '2011-10-30', 36200),
('Lee', 'Reynolds', 'F.D. Roosevelt HS', '1993-05-22', 65000),
('Samuel', 'Cole', 'Myers Middle School', '2005-08-01', 43500),
('Samantha', 'Bush', 'Myers Middle School', '2011-10-30', 36200),
('Betty', 'Diaz', 'Myers Middle School', '2005-08-30', 43500),
('Kathleen', 'Roush', 'F.D. Roosevelt HS', '2010-10-22', 38500
);

SELECT * FROM teachers;											--select all columns

SELECT last_name, first_name, salary FROM teachers;				--select specific columns

SELECT DISTINCT school FROM teachers;							--eliminates duplicates and shows only unique values

SELECT DISTINCT school, salary FROM teachers;

SELECT first_name, last_name, salary
FROM teachers
ORDER BY salary DESC;											--order by column or columns

SELECT last_name, school, hire_date
FROM teachers
ORDER BY school ASC, hire_date DESC;

SELECT last_name, school, hire_date
FROM teachers
WHERE school = 'Myers Middle School';							--find rows that match a specific value

SELECT school
FROM teachers
WHERE school != 'F.D. Roosevelt HS';							--all rows, with exceptions

SELECT first_name, last_name, school, salary
FROM teachers
WHERE salary BETWEEN 40000 AND 65000;							--between a range (inclusive)

SELECT first_name
FROM teachers
WHERE first_name ILIKE 'sam%';									--comparison operators, ILIKE is case insensitive

SELECT *
FROM teachers
WHERE last_name = 'Cole'
OR last_name = 'Bush';											--operator OR

SELECT *
FROM teachers
WHERE school = 'F.D. Roosevelt HS'
AND (salary < 38000 OR salary > 40000);							--operator AND

SELECT first_name, last_name, school, hire_date, salary
FROM teachers
WHERE school LIKE '%Roos%'
ORDER BY hire_date DESC;

-- TIY CHAP 2

--List of teachers in each school that lists the schools in alphabetical order along with teachers ordered by last name A–Z
SELECT school, last_name, first_name							--En esta sección reacomodé los nombres para que se imprimieran de acuerdo al ordenamiento
FROM teachers
ORDER BY school DESC, last_name ASC;							--Error: ORDER BY school, last_name DESC;

--Find the one teacher whose first name starts with the letter S and who earns more than $40,000
SELECT *
FROM teachers
WHERE first_name ILIKE 's%'
AND salary > 40000;

--Rank teachers hired since January 1, 2010, ordered by highest paid to lowest
SELECT *
FROM teachers
WHERE hire_date > '2010-01-01'
ORDER BY salary DESC;