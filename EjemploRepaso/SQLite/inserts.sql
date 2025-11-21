INSERT INTO CLIENTES (NumCliente, NombreCliente, ApellidoCliente, Direccion, Barrio, Ciudad, CodigoPostal)
VALUES
(154, 'Juan',   'Pérez',     'Cra 45 # 22-10', 'Chapinero',   'Bogotá',    110231),
(12,  'Ana',    'Rodríguez', 'Cll 9 # 56-21',  'El Poblado',  'Medellín',  050021),
(87,  'Miguel', 'Castro',    'Cra 14 # 33-18', 'Teusaquillo', 'Bogotá',    111311);

INSERT INTO ARTICULOS (CodArticulo, Articulo, Precio)
VALUES
(310, 'Camiseta deportiva',   35000),
(215, 'Gorra ajustable',      28000),
(410, 'Audífonos Bluetooth',  95000),
(521, 'Café premium 500g',    42000),
(330, 'Termo de acero',       55000),
(780, 'Mochila viajera',      120000);

INSERT INTO FACTURAS (NumFactura, Fecha, NumCliente)
VALUES
(1, '2023-02-01', 154),
(2, '2023-03-02', 12),
(3, '2023-08-05', 87);


INSERT INTO DETALLE_FACTURA (NumFactura, LineaFactura, CodArticulo, Cantidad)
VALUES
(1, 1, 310, 1),   -- Factura 1, línea 1: Camiseta
(1, 2, 215, 1),   -- Factura 1, línea 2: Gorra
(1, 3, 410, 1),   -- Factura 1, línea 3: Audífonos
(2, 1, 521, 2),   -- Factura 2, línea 1: Café x2
(2, 2, 330, 1),   -- Factura 2, línea 2: Termo
(3, 1, 780, 1);   -- Factura 3, línea 1: Mochila

--Aquí tenemos una clave primaria compuesta, por lo que no se puede repetir la combinación de NumFactura y LineaFactura
--Por ejemplo (1, 1, 215, 1); -- Esto daría error porque la línea 1 de la factura 1 ya existe
--Si se quisiera agregar otro artículo a la factura 1, debería ser con una línea diferente, por ejemplo:
--(1, 4, 215, 1); -- Esto sería válido, agregando una línea 4 a la factura 1
-- similar para las demás facturas.
--En este caso es valido tener la clave primaria compuesta porque una factura puede tener múltiples líneas, cada una con un artículo diferente.
--Además, las claves foráneas aseguran que los NumCliente y CodArticulo referenciados existan en sus respectivas tablas.
-- Así mantenemos la integridad referencial en la base de datos.
-- Nota: Se deben asegurar que los datos insertados aquí coincidan exactamente con los esperados en las consultas (queries.sql) para evitar errores.