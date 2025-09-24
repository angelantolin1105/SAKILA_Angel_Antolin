USE sakila;

-- Obtener todos los datos de las tablas actor, film y customer

SELECT * FROM actor;
SELECT * FROM film;
SELECT * FROM customer;

-- Obtener títulos de películas

SELECT title FROM film;

-- Obtener una lista única de idiomas de las películas bajo el alias language

SELECT DISTINCT name AS language FROM language;

-- 5.1 ¿Cuántas tiendas tiene la empresa?

SELECT COUNT(*) AS numero_de_tiendas FROM store;

-- 5.2 ¿Cuántos empleados tiene la empresa?

SELECT COUNT(*) AS numero_de_empleados FROM staff;

-- 5.3 ¿Devolver una lista solo con los nombres de los empleados?

SELECT first_name, last_name FROM staff;

-- Seleccionar todos los actores con el nombre "Scarlett"

SELECT * FROM actor
WHERE first_name = 'Scarlett';

-- Seleccionar todos los actores con el apellido "Johansson"

SELECT * FROM actor
WHERE last_name = 'Johansson';

-- Cuántas películas están disponibles para alquilar? Esto se puede verificar viendo el inventario total disponible

SELECT COUNT(*) AS peliculas_disponibles_para_alquilar FROM inventory;

-- ¿Cuántas películas se han alquilado? Cada registro en rental representa un alquiler

SELECT COUNT(*) AS peliculas_alquiladas FROM rental;

-- ¿Cuál es el período de alquiler más corto y más largo?

SELECT 
  MIN(rental_duration) AS periodo_mas_corto_alquiler,
  MAX(rental_duration) AS periodo_mas_largo_alquiler
FROM film;

-- ¿Cuál es la duración más corta y más larga de una película?

SELECT 
  MIN(length) AS duracion_minima,
  MAX(length) AS duracion_maxima
FROM film;

-- ¿Cuál es la duración media de una película?

SELECT 
  ROUND(AVG(length), 2) AS duracion_media
FROM film;

-- ¿Cuál es la duración promedio expresada en formato (horas, minutos)?

SELECT 
  FLOOR(AVG(length) / 60) AS duracion_media_horas,
  ROUND(AVG(length) % 60) AS duracion_media_minutos
FROM film;

-- ¿Cuántas películas duran más de 3 horas?

SELECT COUNT(*) AS peliculas_mas_de_3_horas
FROM film
WHERE length > 180;

-- Formatear el nombre y el correo electrónico

SELECT 
  CONCAT(first_name, ' ', UPPER(last_name), ' - ', email) AS contacto_formateado
FROM customer;

-- ¿Cuál es la duración del título más largo de una película?

SELECT 
  MAX(CHAR_LENGTH(title)) AS titulo_mas_largo
FROM film;