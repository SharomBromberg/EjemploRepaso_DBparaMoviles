SELECT * FROM Ordenes;
SELECT * FROM Empleados WHERE CARGO = 'Vendedora';
SELECT NOMBRE, PRECIO FROM Productos WHERE CANTIDAD < 80;

-- seleccionar un cliente atendido por un empleado especifico
SELECT C.NOMBRE AS Cliente, E.NOMBRE AS Empleado
