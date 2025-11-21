# Manual de Normalización  
## Ejemplo: Sistema de Facturación

## Introducción
Este documento describe el proceso de normalización realizado sobre la información de facturación de una tienda 
Se detalla la función de cada tabla y cada clave generada durante la normalización.
El objetivo es mostrar el procedimiento paso a paso aplicado al conjunto de datos original, hasta obtener un modelo totalmente normalizado en Primera, Segunda y Tercera Forma Normal unicamente.

 Verificación Inicial de la Tabla Original

Antes de normalizar vamos a:

1. **Verificar duplicados.**  
2. **Verificar atomicidad de los campos.**  
3. **Identificar si existe una clave primaria.**

### **Tabla Original**

| Num Factura | Fecha       | Cliente       | Num Cliente | Dirección                                      | Línea Factura | Artículo              | Cod Artículo | Cantidad | Precio      |
|-------------|-------------|---------------|-------------|------------------------------------------------|----------------|------------------------|--------------|----------|-------------|
| 1           | 01/02/2023  | Juan Pérez    | 154         | Cra 45 # 22-10, Chapinero, Bogotá, 110231     | 1              | Camiseta deportiva    | 310          | 1        | 35.000 COP  |
| 1           | 02/02/2023  | Juan Pérez    | 154         | Cra 45 # 22-10, Chapinero, Bogotá, 110231     | 2              | Gorra ajustable       | 215          | 2        | 28.000 COP  |
| 1           | 03/02/2023  | Juan Pérez    | 154         | Cra 45 # 22-10, Chapinero, Bogotá, 110231     | 3              | Audífonos Bluetooth   | 410          | 1        | 95.000 COP  |
| 2           | 02/03/2023  | Ana Rodríguez | 12          | Cll 9 # 56-21, El Poblado, Medellín, 050021   | 1              | Café premium 500g     | 521          | 2        | 42.000 COP  |
| 2           | 03/03/2023  | Ana Rodríguez | 12          | Cll 9 # 56-21, El Poblado, Medellín, 050021   | 2              | Termo de acero        | 330          | 1        | 55.000 COP  |
| 3           | 05/08/2023  | Miguel Castro | 87          | Cra 14 # 33-18, Teusaquillo, Bogotá, 111311   | 1              | Mochila viajera       | 780          | 1        | 120.000 COP |

# Proceso de Normalización Paso a Paso

## Paso 1: Identificación de Problemas
En la tabla inicial se detectaron los siguientes problemas estructurales:

- Existencia de campos con varios datos dentro de una misma celda (dirección completa con calle, barrio, ciudad y código postal).
- Presencia de un campo de precio con valores mezclados (números más texto "COP").
- Repetición de datos del cliente en cada línea de factura.
- Ausencia de una clave primaria explícita.
- Dependencia de datos de cliente y factura mezclados con las líneas de detalle.
- Una factura contenía varias líneas, pero todo estaba almacenado en una sola tabla.


## Paso 2: Primera Forma Normal (1NF)
Acciones que se deben realizar:

- Vamos a separar de la dirección en componentes atómicos (dirección, barrio, ciudad y código postal).
- Convertiremos el precio a un tipo de dato numérico homogéneo, es decir no tendrá "COP".
- Organizaremos el cliente dividiendo su nombre y apellido.
- Tenemos que garantizar que cada fila represente una línea única de factura y un solo artículo.
- En este ejemplo vamos a definir la clave candidata compuesta formada por número de factura y número de línea de factura.

| Num Factura | Fecha       | NombreCliente | ApellidoCliente | Num Cliente | Dirección       | Barrio     | Ciudad    | CodigoPostal | Línea Factura | Artículo              | Cod Artículo | Cantidad | Precio |
|-------------|-------------|----------------|------------------|-------------|------------------|-------------|-----------|--------------|----------------|------------------------|--------------|----------|--------|
| 1           | 01/02/2023  | Juan           | Pérez            | 154         | Cra 45 # 22-10   | Chapinero  | Bogotá    | 110231       | 1              | Camiseta deportiva    | 310          | 1        | 35000  |
| 1           | 02/02/2023  | Juan           | Pérez            | 154         | Cra 45 # 22-10   | Chapinero  | Bogotá    | 110231       | 2              | Gorra ajustable       | 215          | 2        | 28000  |
| 1           | 03/02/2023  | Juan           | Pérez            | 154         | Cra 45 # 22-10   | Chapinero  | Bogotá    | 110231       | 3              | Audífonos Bluetooth   | 410          | 1        | 95000  |
| 2           | 02/03/2023  | Ana            | Rodríguez        | 12          | Cll 9 # 56-21    | El Poblado | Medellín  | 050021       | 1              | Café premium 500g     | 521          | 2        | 42000  |
| 2           | 03/03/2023  | Ana            | Rodríguez        | 12          | Cll 9 # 56-21    | El Poblado | Medellín  | 050021       | 2              | Termo de acero        | 330          | 1        | 55000  |
| 3           | 05/08/2023  | Miguel         | Castro           | 87          | Cra 14 # 33-18   | Teusaquillo | Bogotá   | 111311       | 1              | Mochila viajera       | 780          | 1        | 120000 |

---

**Como Resultado tenemos:**  
Una tabla con todos los campos atómicos, sin valores múltiples y con una clave compuesta que identifica cada línea de factura.


## Paso 3: Segunda Forma Normal (2NF)
Para llegar a la Segunda Forma Normaluna tabla debe cumplir si o si con 1NF y tener una **clave primaria compuesta**, entonces:
Hay que verificar que la clave primaria sea compuesta y analizar dependencias parciales.,

Ahora, los atributos dependientes solo del número de factura son:

- Fecha  
- NombreCliente  
- ApellidoCliente  
- NumCliente  
- Dirección  
- Barrio  
- Ciudad  

Por lo tanto, deben separarse en otra tabla para que ya no dependan de una parte de la clave compuesta.


**Resultado:**  
Cada tabla contiene atributos que dependen de toda su clave primaria.
Después de eliminar las dependencias parciales, la tabla original se divide en:

### **1. FACTURA_CLIENTE (encabezado de factura)**  
Contiene los datos dependientes de NumFactura:

| Num Factura | Fecha       | NombreCliente | Cliente   | Num Cliente | Dirección        | Barrio      | Ciudad    |
|-------------|-------------|----------------|-----------|-------------|-------------------|--------------|-----------|
| 1           | 01/02/2023  | Juan           | Pérez     | 154         | Cra 45 # 22-10    | Chapinero   | Bogotá    |
| 1           | 02/02/2023  | Juan           | Pérez     | 154         | Cra 45 # 22-10    | Chapinero   | Bogotá    |
| 1           | 03/02/2023  | Juan           | Pérez     | 154         | Cra 45 # 22-10    | Chapinero   | Bogotá    |
| 2           | 02/03/2023  | Ana            | Rodríguez | 12          | Cll 9 # 56-21     | El Poblado  | Medellín  |
| 2           | 03/03/2023  | Ana            | Rodríguez | 12          | Cll 9 # 56-21     | El Poblado  | Medellín  |
| 3           | 05/08/2023  | Miguel         | Castro    | 87          | Cra 14 # 33-18    | Teusaquillo | Bogotá    |


### **2. FACTURA (detalle de líneas)**  
Contiene los atributos que dependen de TODA la clave compuesta:

| Num Factura | Línea Factura | Artículo              | Cod Artículo | Cantidad | Precio |
|-------------|----------------|------------------------|--------------|----------|--------|
| 1           | 1              | Camiseta deportiva    | 310          | 1        | 35000  |
| 1           | 2              | Gorra ajustable       | 215          | 1        | 28000  |
| 1           | 3              | Audífonos Bluetooth   | 410          | 1        | 95000  |
| 2           | 1              | Café premium 500g     | 521          | 2        | 42000  |
| 2           | 2              | Termo de acero        | 330          | 1        | 55000  |
| 3           | 1              | Mochila viajera       | 780          | 1        | 120000 |


## Paso 4: Tercera Forma Normal (3NF)

La 3NF revisa y elimina **dependencias transitivas**, es decir:  
A -> B -> C  
(donde A es clave, B es no clave, y C depende de B)

Hay que revisar dependencias transitivas y se verificar que ningún atributo no clave dependa de otro atributo no clave.  

En la tabla FACTURA_CLIENTE se puede identificar que atributos como:

- NombreCliente  
- Cliente (apellido)  
- Dirección  
- Barrio  
- Ciudad  
- CodigoPostal  

dependen del **NumCliente**, no directamente de NumFactura.

Entonces,  para cumplir 3NF, se separan las entidades:

- Los datos del **cliente** deben estar en su propia tabla.  
- Los datos del **artículo** deben estar en su propia tabla.  
- La tabla FACTURAS debe contener solo información del encabezado.  
- La tabla DETALLE_FACTURA solo información del detalle.  

**Resultado:**  
El conjunto de tablas cumple completamente con la Tercera Forma Normal.

### **1. FACTURAS**

| Num Factura | Fecha       | Num Cliente |
|-------------|-------------|-------------|
| 1           | 01/02/2023  | 154         |
| 2           | 02/03/2023  | 12          |
| 3           | 05/08/2023  | 87          |



### **2. DETALLE_FACTURA**

| Num Factura | Línea Factura | Cod Artículo | Cantidad |
|-------------|----------------|--------------|----------|
| 1           | 1              | 310          | 1        |
| 1           | 2              | 215          | 1        |
| 1           | 3              | 410          | 1        |
| 2           | 1              | 521          | 2        |
| 2           | 2              | 330          | 1        |
| 3           | 1              | 780          | 1        |



### **3. CLIENTES**

| NombreCliente | Cliente   | Num Cliente | Dirección        | Barrio      | Ciudad    | CodigoPostal |
|----------------|-----------|-------------|-------------------|--------------|-----------|--------------|
| Juan           | Pérez     | 154         | Cra 45 # 22-10    | Chapinero   | Bogotá    | 110231       |
| Ana            | Rodríguez | 12          | Cll 9 # 56-21     | El Poblado  | Medellín  | 050021       |
| Miguel         | Castro    | 87          | Cra 14 # 33-18    | Teusaquillo | Bogotá    | 111311       |


### **4. ARTICULOS**

| Cod Artículo | Artículo            | Precio |
|--------------|----------------------|--------|
| 310          | Camiseta deportiva   | 35000 |
| 215          | Gorra ajustable      | 28000 |
| 410          | Audífonos Bluetooth  | 95000 |
| 521          | Café premium 500g    | 42000 |
| 330          | Termo de acero       | 55000 |
| 780          | Mochila viajera      | 120000 |


# Descripción de las Tablas y sus Funciones

## CLIENTES
- Almacena información del cliente.
- Se identifica por una clave primaria.
- Contiene datos permanentes como nombre, apellido, dirección y ciudad.
- Se relaciona con FACTURAS **a través de su clave primaria, que aparece como clave foránea en la tabla FACTURAS.**

## FACTURAS
- Almacena información general de las facturas.
- Su clave primaria es el número de factura.
- Contiene una clave foránea del cliente que emitió la factura.
- Puede tener varias líneas de detalle asociadas.

## ARTICULOS
- Contiene datos de los productos disponibles para facturar.
- Identificados por una clave primaria.
- Su descripción y precio dependen de esa clave.

## DETALLE_FACTURA
- Almacena cada línea de una factura.
- Clave primaria compuesta: número de factura y número de línea.
- Incluye la cantidad y el artículo comprado.
- Contiene claves foráneas hacia FACTURAS (NumFactura) y ARTICULOS (CodArticulo).
- Representa la relación muchos a muchos entre facturas y artículos.

- **En este caso es valido tener la clave primaria compuesta porque una factura puede tener múltiples líneas, cada una con un artículo diferente.**
- **Además, las claves foráneas aseguran que los NumCliente y CodArticulo referenciados existan en sus respectivas tablas.**

# Descripción de las Claves Utilizadas

## Clave Primaria de CLIENTES
- Identifica de forma única a cada cliente.
- Permite relacionarlo con sus facturas.

## Clave Primaria de FACTURAS
- Identifica cada factura emitida.
- Permite vincular múltiples líneas de detalle.

## Clave Primaria de ARTICULOS
- Identifica cada artículo del catálogo.
- Facilita el mantenimiento del inventario.

## Clave Primaria Compuesta en DETALLE_FACTURA
- Número de factura + número de línea.
- Distingue los diferentes artículos dentro de una misma factura.
- Evita duplicación de líneas.
- Totalmente válida para normalización en 3FN.

## Claves Foráneas en DETALLE_FACTURA
- Número de factura - FACTURAS.
- Código de artículo - ARTICULOS.
- Garantizan integridad referencial.


# Resumen del Modelo Obtenido
- El proceso generó cuatro tablas: CLIENTES, FACTURAS, ARTICULOS y DETALLE_FACTURA.
- Todas cumplen completamente con la Tercera Forma Normal.
- Los datos están organizados sin redundancia y con dependencias correctas.
- El modelo refleja un sistema real de facturación donde:
  - Un cliente obtiene facturas.
  - Cada factura tiene varias líneas de detalle.
  - Cada línea corresponde a un artículo específico.