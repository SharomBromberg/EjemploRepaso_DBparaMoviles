-- Consultas de ejemplo para la base de datos de ejemplo2
-- 1. Seleccionar todos los alumnos
SELECT * FROM alumno;
-- 2. Seleccionar todos los grupos
SELECT * FROM grupo;

-- 3. Seleccionar alumnos mayores de 30 años
SELECT * FROM alumno WHERE edad > 30;

-- 4. Seleccionar grupos que tienen el módulo 'Backend'
SELECT * FROM grupo WHERE modulo = 'Backend';

SELECT id_grupo, COUNT(*) AS numero_de_alumnos FROM alumno GROUP BY id_grupo;

-- 6. Obtener el promedio de edad de los alumnos
SELECT AVG(edad) AS edad_promedio FROM alumno;

-- 7. Listar alumnos junto con el nombre del grupo al que pertenecen
SELECT a.nombre AS nombre_alumno, g.nombre AS nombre_grupo
FROM alumno a
JOIN grupo g ON a.id_grupo = g.nombre;

-- -- 8. Seleccionar grupos con más de 2 alumnos
-- SELECT g.nombre, COUNT(a.id) AS numero_de_alumnos
-- FROM grupo g
-- JOIN alumno a ON g.nombre = a.id_grupo
-- GROUP BY g.nombre
-- HAVING COUNT(a.id) > 2;

-- 9. Actualizar la edad de un alumno específico
UPDATE alumno SET edad = 30 WHERE nombre = 'Juan';
UPDATE alumno SET correo = 'juan123@gmail.com' WHERE nombre = 'Juan';
-- -- 10. Eliminar un alumno específico
DELETE FROM alumno WHERE nombre = 'Martina';

-- no WHERE nombre = 'Jose';
-- -- 11. Insertar un nuevo grupo
INSERT INTO grupo (id, nombre, dias, modulo) VALUES (3327, 'grupo5', 'Viernes', 'Python');

SELECt * FROM grupo WHERE dias = 'Viernes';