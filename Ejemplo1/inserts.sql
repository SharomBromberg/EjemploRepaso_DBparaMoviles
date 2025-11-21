INSERT INTO Empleados (ID, NOMBRE, EDAD, CARGO) VALUES
(1, 'Juan Perez', 30, 'Gerente'),
(2, 'Ana Gomez', 25, 'Vendedora'),
(3, 'Luis Martinez', 28, 'Cajero'),
(4, 'Julia Rodriguez', 32, 'chef'),
(5, 'Carlos Sanchez', 29, 'Mesero');

INSERT INTO Productos (ID, NOMBRE, PRECIO, CANTIDAD) VALUES
(00, 'pizza' , 8.99, 50),
(01, 'hamburguesa', 5.49, 100),
(02, 'ensalada', 4.99, 75),
(03, 'refresco', 1.99, 200),
(04, 'postre', 3.49, 80);

INSERT INTO Clientes (ID, NOMBRE, EMAIL, TELEFONO) VALUES
(000, 'Maria Lopez', 'maria.lopez@example.com', '555-1234'),
(001, 'Pedro Fernandez', 'pedro.fernandez@example.com', '555-5678'),
(002, 'Sofia Ramirez', 'sofia.ramirez@example.com', '555-9012'),
(003, 'Diego Torres', 'diego.torres@example.com', '555-3456');


INSERT INTO Ordenes (ID, CLIENTE_ID, EMPLEADO_ID, FECHA, TOTAL) VALUES
(0000, 000, 3, '2024-01-15', 15.48),
(0001, 001, 2, '2024-01-16', 22.97),
(0002, 002, 1, '2024-01-17', 9.98),
(0003, 003, 4, '2024-01-18', 12.47);