--Insertar varios valores en una sola query

INSERT INTO grupo (id, nombre, dias, modulo) VALUES
	(2717,'grupo1', 'Martes y jueves', 'Backend'),
	(2817,'grupo2', 'Lunes y miercoles', 'React'),
	(2617,'grupo3', 'Lunes y miercoles', 'Backend'),
	(3217,'grupo4',  'Martes y jueves', 'Javascript');

INSERT INTO alumno (id, nombre, correo, edad, id_grupo)
VALUES
	(01,'Juan', 'juan@gcorreo.com', 32, 2717),
	(02, 'Romina', 'romina@gcorreo.com', 34, 2817),
	(03, 'Lucas', 'lucas@gcorreo.com', 28, 2617),
	(04, 'Martina', 'martina@hotcorreo.com', 26, 2717),
	(05,'Jose', 'jose@hotcorreo.com', 29, 3217),
	(06, 'Aldana', 'aldana@hotcorreo.com', 24, 2817);

