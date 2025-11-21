--Paso a paso de cada ejemplo de consulta en sqlite explicado a detalle:
--Al fnal de este documento se explica para que sirve cada elemento de la consulta

--EJEMPLO 1: Ver todas las facturas con datos de cliente
SELECT f.NumFactura, -- selecciona el número de factura
       f.Fecha, -- selecciona la fecha de la factura
       c.NombreCliente, -- selecciona el nombre del cliente
       c.ApellidoCliente -- selecciona el apellido del cliente
FROM FACTURAS f --Aqui le damos un alias a la tabla FACTURAS como "f" y le estamos diciendo a sqlite que 
--queremos obtener datos de la tabla "FACTURAS"
JOIN CLIENTES c ON f.NumCliente = c.NumCliente; -- aqui le damos un alias a la tabla CLIENTES como "c" y 
--hacemos la relación entre las tablas usando NumCliente que es una clave foranea en la tabla FACTURAS 
--y es una clave primaria en la tabla CLIENTES

--EJEMPLO2: Ver detalle de una factura específica (por ejemplo, la factura 1, este se puede cambiar a cualquier otra factura)
SELECT df.NumFactura,
       df.LineaFactura,
       a.Articulo,
       df.Cantidad,
       a.Precio,
       (df.Cantidad * a.Precio) AS Subtotal -- aquí calculamos el subtotal por línea esto significa cantidad por precio 
       --y le colocamos una etiqueta AS Subtotal, esto mostrará una nueva columna SOLO EN LAS CONSULTAS llamada Subtotal
FROM DETALLE_FACTURA df -- damos un alias a la tabla DETALLE_FACTURA como "df" de la tabala detalle_factura
JOIN ARTICULOS a ON df.CodArticulo = a.CodArticulo -- damos un alias a la tabla ARTICULOS como "a" y hacemos la relación entre las tablas
WHERE df.NumFactura = 3 -- aquí especificamos la factura que queremos ver, en este caso la factura 3
ORDER BY df.LineaFactura; -- ordenamos el resultado por la línea de factura para que se vea en orden


--EJEMPLO3: ver detalles del cliente en una factura específica (por ejemplo, la factura 1)
SELECT f.NumFactura,
       f.Fecha,
       c.NombreCliente,
       c.ApellidoCliente,
       c.Direccion,
       c.Barrio,
       c.Ciudad,
       c.CodigoPostal
FROM FACTURAS f
JOIN CLIENTES c ON f.NumCliente = c.NumCliente
WHERE f.NumFactura = 1 ;
  
--EJEMPLO4: sumar el total de una factura específica 
SELECT df.NumFactura,
       SUM(df.Cantidad * a.Precio) AS TotalFactura
FROM DETALLE_FACTURA df
JOIN ARTICULOS a ON df.CodArticulo = a.CodArticulo --Esto es una relación entre tablas
WHERE df.NumFactura = 1 ; -- factura especifica

--EJEMPLO5: MODIFICAR DATOS DE UNA FACTURA, POR EJEMPLO INSERTAR UN NUEVO ARTICULO EN LA FACTURA 3
UPDATE DETALLE_FACTURA
SET Cantidad = 2
WHERE NumFactura = 3
  AND LineaFactura = 1;


--EJEMPLO6: agregar una nueva linea a una misma factura (FACTURA 3)
INSERT INTO DETALLE_FACTURA (NumFactura, LineaFactura, CodArticulo, Cantidad)
VALUES (3, 2, 215, 2);  -- Agregar 2 gorras ajustables a la factura 3

--EJEMPLO7: ahora ver el detalle de la factura 3 para confirmar
SELECT df.NumFactura,
       df.LineaFactura,
       a.Articulo,
       df.Cantidad,
       a.Precio,
       (df.Cantidad * a.Precio) AS Subtotal
FROM DETALLE_FACTURA df
JOIN ARTICULOS a ON df.CodArticulo = a.CodArticulo
WHERE df.NumFactura = 3
ORDER BY df.LineaFactura;

--EJEMPLO8: ver los datos del cliente para cada factura
SELECT f.NumFactura,
       f.Fecha,
       c.NombreCliente,
       c.ApellidoCliente,
       c.Direccion,
       c.Barrio,
       c.Ciudad,
       c.CodigoPostal   
FROM FACTURAS f
JOIN CLIENTES c ON f.NumCliente = c.NumCliente;

--EJEMPLO9: ver el total de todas las facturas con datos de cliente
SELECT f.NumFactura,
       c.NombreCliente,
       c.ApellidoCliente,
       SUM(df.Cantidad * a.Precio) AS TotalFactura
FROM FACTURAS f
JOIN CLIENTES c ON f.NumCliente = c.NumCliente
JOIN DETALLE_FACTURA df ON f.NumFactura = df.NumFactura
JOIN ARTICULOS a ON df.CodArticulo = a.CodArticulo
GROUP BY f.NumFactura, c.NombreCliente, c.ApellidoCliente;


--EJEMPLO10: ver el total de todas las facturas con datos de cliente y ordenar de mayor a menor total
SELECT f.NumFactura,
       c.NombreCliente,
       c.ApellidoCliente,
       SUM(df.Cantidad * a.Precio) AS TotalFactura
FROM FACTURAS f
JOIN CLIENTES c ON f.NumCliente = c.NumCliente
JOIN DETALLE_FACTURA df ON f.NumFactura = df.NumFactura
JOIN ARTICULOS a ON df.CodArticulo = a.CodArticulo
GROUP BY f.NumFactura, c.NombreCliente, c.ApellidoCliente
ORDER BY TotalFactura DESC;

--EJEMPLO11: mostrar los datos de una factura con los subtotales y el total de la suma de los subtotales
SELECT f.NumFactura,    
       c.NombreCliente,
       c.ApellidoCliente,
       a.Articulo,
       df.Cantidad,
       a.Precio,
       (df.Cantidad * a.Precio) AS Subtotal 
FROM FACTURAS f
JOIN CLIENTES c ON f.NumCliente = c.NumCliente
JOIN DETALLE_FACTURA df ON f.NumFactura = df.NumFactura
JOIN ARTICULOS a ON df.CodArticulo = a.CodArticulo
WHERE f.NumFactura = 2;
-- sumar el total de la factura mostrada
SELECT f.NumFactura,
       SUM(df.Cantidad * a.Precio) AS TotalFactura
FROM FACTURAS f
JOIN DETALLE_FACTURA df ON f.NumFactura = df.NumFactura
JOIN ARTICULOS a ON df.CodArticulo = a.CodArticulo
WHERE f.NumFactura = 2;


--EJEMPLO12: eliminar una línea de una factura, por ejemplo la línea 2 de la factura 1
DELETE FROM DETALLE_FACTURA 
WHERE NumFactura = 1
  AND LineaFactura = 2; 
--ver el detalle de la factura 1 para confirmar
SELECT df.NumFactura,
       df.LineaFactura,
       a.Articulo,
       df.Cantidad,
       a.Precio,
       (df.Cantidad * a.Precio) AS Subtotal
FROM DETALLE_FACTURA df
JOIN ARTICULOS a ON df.CodArticulo = a.CodArticulo
WHERE df.NumFactura = 1
ORDER BY df.LineaFactura;
--actualizar la siguiente linea de la factura para que sea 2 y en el
UPDATE DETALLE_FACTURA
SET LineaFactura = LineaFactura - 1
WHERE NumFactura = 1
  AND LineaFactura > 2;
--ver el detalle de la factura 1 para confirmar la actualización
SELECT df.NumFactura,
       df.LineaFactura,
       a.Articulo,
       df.Cantidad,
       a.Precio,
       (df.Cantidad * a.Precio) AS Subtotal
FROM DETALLE_FACTURA df
JOIN ARTICULOS a ON df.CodArticulo = a.CodArticulo
WHERE df.NumFactura = 1


--EJEMPLO13: Total histórico comprado por cada cliente
SELECT c.NumCliente,
       c.NombreCliente,
       c.ApellidoCliente,
       SUM(df.Cantidad * a.Precio) AS TotalComprado
FROM CLIENTES c
JOIN FACTURAS f       ON c.NumCliente = f.NumCliente
JOIN DETALLE_FACTURA df ON f.NumFactura = df.NumFactura
JOIN ARTICULOS a      ON df.CodArticulo = a.CodArticulo
GROUP BY c.NumCliente, c.NombreCliente, c.ApellidoCliente
ORDER BY TotalComprado DESC;

--EJEMPLO14: Facturas de un cliente en un rango de fechas
SELECT f.NumFactura,
       f.Fecha,
       c.NombreCliente,
       c.ApellidoCliente,
       SUM(df.Cantidad * a.Precio) AS TotalFactura
FROM FACTURAS f
JOIN CLIENTES c        ON f.NumCliente = c.NumCliente
JOIN DETALLE_FACTURA df ON f.NumFactura = df.NumFactura
JOIN ARTICULOS a       ON df.CodArticulo = a.CodArticulo
WHERE c.NumCliente = 154              -- aquí eliges el cliente
  AND f.Fecha BETWEEN '2023-02-01' AND '2023-08-05'
GROUP BY f.NumFactura, f.Fecha, c.NombreCliente, c.ApellidoCliente
ORDER BY f.Fecha;


--DESCRIPCIÓN DE CADA ELEMENTO DE LA CONSULTA:
--SELECT: Especifica las columnas que queremos ver en el resultado.
--FROM: Indica la tabla principal de donde se obtendrán los datos.
--JOIN: Permite combinar filas de dos o más tablas basándose en una condición relacionada entre ellas.
--ON: Define la condición para la combinación de tablas en una cláusula JOIN.
--WHERE: Filtra los registros para incluir solo aquellos que cumplen una condición específica.
--GROUP BY: Agrupa los resultados que tienen los mismos valores en columnas especificadas, útil para funciones de agregación.
--ORDER BY: Ordena los resultados según una o más columnas, ya sea en orden ascendente (ASC) o descendente (DESC).
--UPDATE: Modifica los datos existentes en una tabla.
--INSERT INTO: Agrega nuevos registros a una tabla.
--DELETE FROM: Elimina registros de una tabla basándose en una condición.
--SET: Especifica las columnas y los nuevos valores para una operación de actualización (UPDATE).
--AS: Proporciona un alias para una columna o tabla, facilitando la lectura del resultado.
--SUM(): Es una función de agregación que calcula la suma total de una columna numérica.
--COUNT(): Es una función de agregación que cuenta el número de filas que cumplen una condición específica.
--AVG(): Es una función de agregación que calcula el valor promedio de una columna numérica.
--MIN() y MAX(): Son funciones de agregación que devuelven el valor mínimo y
--BETWEEN: Es un operador utilizado en la cláusula WHERE para filtrar valores dentro de un rango específico.
--DESC: Indica que el ordenamiento debe ser en orden descendente (de mayor a menor).
--ASC: Indica que el ordenamiento debe ser en orden ascendente (de menor a mayor).

--UNA CONSULTA SIEMPRE DEBE TENER: 
--SELECT y FROM
--LAS DEMÁS CLAUSULAS SON OPCIONALES Y SE USAN SEGÚN LA NECESIDAD DE CADA CONSULTA. 