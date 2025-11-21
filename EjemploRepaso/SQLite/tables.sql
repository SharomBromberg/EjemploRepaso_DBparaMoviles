DROP TABLE IF EXISTS CLIENTES;
DROP TABLE IF EXISTS ARTICULOS;
DROP TABLE IF EXISTS FACTURAS;
DROP TABLE IF EXISTS DETALLE_FACTURA;

PRAGMA foreign_keys = ON;

CREATE TABLE CLIENTES ( -- estos datos deben ser identicos en inserts y queries, si son diferentes dara error
    NumCliente     INTEGER PRIMARY KEY,
    NombreCliente  TEXT NOT NULL,
    ApellidoCliente TEXT NOT NULL,
    Direccion      TEXT NOT NULL,
    Barrio         TEXT NOT NULL,
    Ciudad         TEXT NOT NULL,
    CodigoPostal   INTEGER (6) NOT NULL
);

CREATE TABLE ARTICULOS (
    CodArticulo INTEGER PRIMARY KEY,
    Articulo    TEXT NOT NULL,
    Precio      REAL NOT NULL
);

CREATE TABLE FACTURAS (
    NumFactura  INTEGER PRIMARY KEY,
    Fecha       TEXT NOT NULL,          -- la podemos manejar como TEXT 'YYYY-MM-DD'
    NumCliente  INTEGER NOT NULL,
    FOREIGN KEY (NumCliente) REFERENCES CLIENTES(NumCliente)
);

CREATE TABLE DETALLE_FACTURA (
    NumFactura   INTEGER NOT NULL,
    LineaFactura INTEGER NOT NULL,
    CodArticulo  INTEGER NOT NULL,
    Cantidad     INTEGER NOT NULL,
    -- Clave primaria compuesta: combinación única
    PRIMARY KEY (NumFactura, LineaFactura),
    -- Claves foráneas:
    FOREIGN KEY (NumFactura)  REFERENCES FACTURAS(NumFactura),
    FOREIGN KEY (CodArticulo) REFERENCES ARTICULOS(CodArticulo)
);
